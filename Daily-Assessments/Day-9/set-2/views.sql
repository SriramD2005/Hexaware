USE InsurancePremiumDB;
GO

CREATE OR ALTER VIEW dbo.vw_policy_due AS
SELECT
    p.policy_id,
    p.policy_number,
    p.customer_id,
    c.customer_name,
    c.email,
    p.agent_id,
    p.renewal_date,
    p.policy_status,
    p.premium_amount
FROM Policy p
JOIN Customer c ON c.customer_id = p.customer_id
WHERE p.renewal_date BETWEEN CAST(SYSUTCDATETIME() AS DATE)
                         AND DATEADD(DAY, 30, CAST(SYSUTCDATETIME() AS DATE));
GO

SELECT * FROM dbo.vw_policy_due;
GO
