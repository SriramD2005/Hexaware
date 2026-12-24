USE BankBalanceGuardDB;
GO

CREATE OR ALTER TRIGGER dbo.trg_AccountTransaction_Audit
ON dbo.AccountTransaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AccountTransactionAudit
    (
        transaction_id,
        action_type,
        old_account_id,
        new_account_id,
        old_amount,
        new_amount,
        old_transaction_type,
        new_transaction_type,
        changed_by,
        changed_at
    )
    SELECT
        COALESCE(i.transaction_id, d.transaction_id),
        CASE
            WHEN i.transaction_id IS NULL THEN 'DELETE'
            WHEN d.transaction_id IS NULL THEN 'INSERT'
            ELSE 'UPDATE'
        END,
        d.account_id,
        i.account_id,
        d.amount,
        i.amount,
        d.transaction_type,
        i.transaction_type,
        SUSER_SNAME(),
        SYSUTCDATETIME()
    FROM inserted i
    FULL OUTER JOIN deleted d ON d.transaction_id = i.transaction_id;
END;
GO

CREATE OR ALTER VIEW dbo.vw_Accounts AS
SELECT account_id, account_name, account_type, balance
FROM dbo.Account;
GO

CREATE OR ALTER TRIGGER dbo.trg_vw_Accounts_Update
ON dbo.vw_Accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE account_type = 'SAVINGS'
          AND balance < 0
    )
        THROW 53001, 'Savings account balance cannot be negative.', 1;

    UPDATE a
    SET account_name = i.account_name,
        account_type = i.account_type,
        balance = i.balance
    FROM dbo.Account a
    JOIN inserted i ON i.account_id = a.account_id;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_AccountTransactionAudit_Protect
ON dbo.AccountTransactionAudit
INSTEAD OF UPDATE, DELETE
AS
BEGIN
    THROW 53002, 'Transaction audit rows cannot be changed or deleted.', 1;
END;
GO
