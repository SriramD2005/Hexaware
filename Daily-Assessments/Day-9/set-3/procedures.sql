USE TelecomBalanceDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberId INT,
    @PlanId INT,
    @NewBalance DECIMAL(10, 2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @SubscriberType VARCHAR(20);
        DECLARE @RechargeAmount DECIMAL(10, 2);
        DECLARE @ValidityDays INT;
        DECLARE @CurrentBalance DECIMAL(10, 2);

        SELECT @SubscriberType = subscriber_type, @CurrentBalance = balance
        FROM Subscriber WITH (UPDLOCK, HOLDLOCK)
        WHERE subscriber_id = @SubscriberId;

        IF @SubscriberType IS NULL
            THROW 52201, 'Subscriber does not exist.', 1;
        IF @SubscriberType <> 'PREPAID'
            THROW 52202, 'Only prepaid subscribers can recharge.', 1;

        SELECT
            @RechargeAmount = amount,
            @ValidityDays = validity_days
        FROM RechargePlan
        WHERE plan_id = @PlanId;

        IF @RechargeAmount IS NULL
            THROW 52203, 'Recharge plan does not exist.', 1;
        IF @RechargeAmount <= 0
            THROW 52204, 'Recharge amount must be greater than zero.', 1;

        UPDATE Subscriber
        SET balance = balance + @RechargeAmount,
            validity_date = DATEADD(DAY, @ValidityDays, validity_date)
        WHERE subscriber_id = @SubscriberId;

        INSERT INTO RechargeHistory
            (subscriber_id, plan_id, recharge_date, amount)
        VALUES
            (@SubscriberId, @PlanId, SYSUTCDATETIME(), @RechargeAmount);

        SELECT @NewBalance = balance
        FROM Subscriber
        WHERE subscriber_id = @SubscriberId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @SubscriberId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @DaysLeft INT;

    SELECT @DaysLeft = DATEDIFF(DAY, CAST(SYSUTCDATETIME() AS DATE), validity_date)
    FROM Subscriber
    WHERE subscriber_id = @SubscriberId;

    RETURN ISNULL(@DaysLeft, 0);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges
(
    @SubscriberId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (5)
        recharge_id,
        plan_id,
        recharge_date,
        amount
    FROM RechargeHistory
    WHERE subscriber_id = @SubscriberId
    ORDER BY recharge_date DESC, recharge_id DESC
);
GO

DECLARE @NewBalance DECIMAL(10, 2);
EXEC dbo.usp_Recharge
    @SubscriberId = 1,
    @PlanId = 1,
    @NewBalance = @NewBalance OUTPUT;

SELECT @NewBalance AS new_balance;
SELECT dbo.fn_ValidityDaysLeft(1) AS validity_days_left;
SELECT * FROM dbo.fn_LastFiveRecharges(1);
GO
