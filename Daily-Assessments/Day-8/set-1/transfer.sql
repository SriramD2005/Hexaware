USE BankFundsDB;
GO

CREATE OR ALTER PROCEDURE dbo.TransferFunds
    @FromAccountId INT,
    @ToAccountId INT,
    @Amount DECIMAL(12, 2),
    @Fee DECIMAL(12, 2) = 0,
    @FailAfterDebit BIT = 0,
    @FailFeePosting BIT = 0,
    @TransactionDate DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT OFF;

    IF @FromAccountId = @ToAccountId
        THROW 51000, 'Source and destination accounts must differ.', 1;
    IF @Amount <= 0 OR @Fee < 0
        THROW 51000, 'Amount must be positive and fee cannot be negative.', 1;

    DECLARE @FromBalance DECIMAL(12, 2);
    DECLARE @ToBalance DECIMAL(12, 2);
    DECLARE @FromStatus VARCHAR(20);
    DECLARE @ToStatus VARCHAR(20);
    DECLARE @TransferId UNIQUEIDENTIFIER = NEWID();

    IF @TransactionDate IS NULL
        SET @TransactionDate = SYSUTCDATETIME();

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @FromBalance = balance, @FromStatus = account_status
        FROM Account WITH (UPDLOCK, HOLDLOCK)
        WHERE account_id = @FromAccountId;

        SELECT @ToBalance = balance, @ToStatus = account_status
        FROM Account WITH (UPDLOCK, HOLDLOCK)
        WHERE account_id = @ToAccountId;

        IF @FromBalance IS NULL OR @ToBalance IS NULL
            THROW 51001, 'Account does not exist.', 1;
        IF @FromStatus <> 'ACTIVE' OR @ToStatus <> 'ACTIVE'
            THROW 51002, 'Both accounts must be active.', 1;
        IF @FromBalance < @Amount
            THROW 51003, 'Insufficient funds.', 1;

        UPDATE Account
        SET balance = balance - @Amount
        WHERE account_id = @FromAccountId;
        SET @FromBalance = @FromBalance - @Amount;

        IF @FailAfterDebit = 1
            THROW 51004, 'Deliberate failure after debit.', 1;

        UPDATE Account
        SET balance = balance + @Amount
        WHERE account_id = @ToAccountId;
        SET @ToBalance = @ToBalance + @Amount;

        INSERT INTO AccountTransaction
            (account_id, transaction_date, transaction_type, amount, balance_after, transfer_id)
        VALUES
            (@FromAccountId, @TransactionDate, 'Transfer Debit', -@Amount, @FromBalance, @TransferId),
            (@ToAccountId, @TransactionDate, 'Transfer Credit', @Amount, @ToBalance, @TransferId);

        SAVE TRANSACTION FeePosting;

        BEGIN TRY
            IF @Fee > 0
            BEGIN
                IF @FromBalance < @Fee
                    THROW 51005, 'Insufficient funds for fee.', 1;

                UPDATE Account
                SET balance = balance - @Fee
                WHERE account_id = @FromAccountId;
                SET @FromBalance = @FromBalance - @Fee;

                INSERT INTO AccountTransaction
                    (account_id, transaction_date, transaction_type, amount, balance_after, transfer_id)
                VALUES
                    (@FromAccountId, @TransactionDate, 'Transfer Fee', -@Fee, @FromBalance, @TransferId);
            END;

            IF @FailFeePosting = 1
                THROW 51006, 'Deliberate fee-posting failure.', 1;
        END TRY
        BEGIN CATCH
            IF XACT_STATE() = 1
            BEGIN
                ROLLBACK TRANSACTION FeePosting;
                PRINT CONCAT('Fee rolled back; transfer retained: ', ERROR_MESSAGE());
            END
            ELSE
                THROW;
        END CATCH;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

DECLARE @BeforeFrom DECIMAL(12, 2);
DECLARE @BeforeTo DECIMAL(12, 2);

SELECT @BeforeFrom = balance FROM Account WHERE account_id = 101;
SELECT @BeforeTo = balance FROM Account WHERE account_id = 102;

BEGIN TRY
    EXEC dbo.TransferFunds
        @FromAccountId = 101,
        @ToAccountId = 102,
        @Amount = 500.00,
        @FailAfterDebit = 1,
        @TransactionDate = '2026-12-20T09:00:00';
END TRY
BEGIN CATCH
    PRINT CONCAT('Transfer rolled back: ', ERROR_MESSAGE());
END CATCH;

SELECT
    account_id,
    balance,
    CASE
        WHEN account_id = 101 AND balance = @BeforeFrom THEN 'UNCHANGED'
        WHEN account_id = 102 AND balance = @BeforeTo THEN 'UNCHANGED'
        ELSE 'CHANGED'
    END AS rollback_check
FROM Account
WHERE account_id IN (101, 102)
ORDER BY account_id;

EXEC dbo.TransferFunds
    @FromAccountId = 101,
    @ToAccountId = 102,
    @Amount = 500.00,
    @Fee = 25.00,
    @FailFeePosting = 1,
    @TransactionDate = '2026-12-20T10:00:00';

SELECT account_id, balance
FROM Account
WHERE account_id IN (101, 102)
ORDER BY account_id;

SELECT transaction_type, COUNT(*) AS row_count
FROM AccountTransaction
WHERE transaction_type LIKE 'Transfer%'
GROUP BY transaction_type
ORDER BY transaction_type;
GO
