USE InsurancePremiumDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
    @PolicyId INT,
    @NoClaimYears INT,
    @NewPremium DECIMAL(12, 2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Status VARCHAR(20);
        DECLARE @BasePremium DECIMAL(12, 2);
        DECLARE @OldPremium DECIMAL(12, 2);

        SELECT
            @Status = policy_status,
            @BasePremium = base_premium,
            @OldPremium = premium_amount
        FROM Policy WITH (UPDLOCK, HOLDLOCK)
        WHERE policy_id = @PolicyId;

        IF @Status IS NULL
            THROW 52101, 'Policy does not exist.', 1;
        IF @Status <> 'ACTIVE'
            THROW 52102, 'Only active policies can be renewed.', 1;
        IF EXISTS (
            SELECT 1
            FROM Claim
            WHERE policy_id = @PolicyId
              AND claim_status = 'PENDING'
        )
            THROW 52103, 'Policy has a pending claim.', 1;
        IF @NoClaimYears < 0
            THROW 52104, 'No-claim years cannot be negative.', 1;

        SET @NewPremium = dbo.fn_PremiumWithNoClaimDiscount(@BasePremium, @NoClaimYears);

        UPDATE Policy
        SET premium_amount = @NewPremium,
            renewal_date = DATEADD(YEAR, 1, renewal_date),
            policy_status = 'ACTIVE'
        WHERE policy_id = @PolicyId;

        INSERT INTO PolicyAudit
            (policy_id, old_premium, new_premium, audit_date)
        VALUES
            (@PolicyId, @OldPremium, @NewPremium, SYSUTCDATETIME());

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(
    @BasePremium DECIMAL(12, 2),
    @NoClaimYears INT
)
RETURNS DECIMAL(12, 2)
AS
BEGIN
    DECLARE @Discount DECIMAL(5, 2) = CASE
        WHEN @NoClaimYears >= 5 THEN 0.20
        WHEN @NoClaimYears >= 3 THEN 0.15
        WHEN @NoClaimYears >= 1 THEN 0.10
        ELSE 0
    END;

    RETURN ROUND(@BasePremium * (1 - @Discount), 2);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_RenewalQuotesForAgent
(
    @AgentId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.policy_id,
        p.policy_number,
        p.customer_id,
        p.renewal_date,
        p.premium_amount AS current_premium,
        dbo.fn_PremiumWithNoClaimDiscount(p.base_premium, 3) AS renewal_quote
    FROM Policy p
    WHERE p.agent_id = @AgentId
);
GO

DECLARE @NewPremium DECIMAL(12, 2);
EXEC dbo.usp_RenewPolicy
    @PolicyId = 101,
    @NoClaimYears = 3,
    @NewPremium = @NewPremium OUTPUT;

SELECT @NewPremium AS new_premium;
SELECT * FROM dbo.fn_RenewalQuotesForAgent(10);
GO
