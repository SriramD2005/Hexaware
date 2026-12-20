USE InsuranceReportingDB;
GO

DECLARE @as_of DATE = '2026-12-20';

-- 1. Policies expiring in the next 30 days
SELECT policy_id, policy_number, end_date
FROM Policy
WHERE policy_status = 'Active'
  AND end_date >= @as_of
  AND end_date < DATEADD(DAY, 30, @as_of)
ORDER BY end_date, policy_id;

-- 2. Premium collected per product
SELECT
    pr.product_name,
    SUM(pp.amount) AS premium_collected
FROM PremiumPayment pp
JOIN Policy p ON p.policy_id = pp.policy_id
JOIN Product pr ON pr.product_id = p.product_id
WHERE pp.payment_status = 'PAID'
GROUP BY pr.product_id, pr.product_name
ORDER BY pr.product_name;

-- 3. Customers with more than one active policy
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM Customer c
JOIN Policy p ON p.customer_id = c.customer_id
WHERE p.policy_status = 'Active'
  AND p.start_date <= @as_of
  AND p.end_date >= @as_of
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1
ORDER BY c.customer_id;

-- 4. Claim ratio per product
WITH PremiumByProduct AS (
    SELECT p.product_id, SUM(pp.amount) AS premium_total
    FROM Policy p
    JOIN PremiumPayment pp ON pp.policy_id = p.policy_id
    WHERE pp.payment_status = 'PAID'
    GROUP BY p.product_id
),
ClaimsByProduct AS (
    SELECT p.product_id, SUM(c.settlement_amount) AS claims_total
    FROM Policy p
    JOIN Claim c ON c.policy_id = p.policy_id
    WHERE c.claim_status = 'Settled'
    GROUP BY p.product_id
)
SELECT
    pr.product_name,
    COALESCE(cb.claims_total, 0) AS claims_total,
    COALESCE(pb.premium_total, 0) AS premium_total,
    CAST(ROUND(
        100.0 * COALESCE(cb.claims_total, 0)
        / NULLIF(pb.premium_total, 0), 2
    ) AS DECIMAL(7, 2)) AS claim_ratio_percent
FROM Product pr
LEFT JOIN PremiumByProduct pb ON pb.product_id = pr.product_id
LEFT JOIN ClaimsByProduct cb ON cb.product_id = pr.product_id
ORDER BY pr.product_name;

-- 5. Policies without claims
SELECT p.policy_id, p.policy_number, p.customer_id
FROM Policy p
WHERE NOT EXISTS (
    SELECT 1
    FROM Claim c
    WHERE c.policy_id = p.policy_id
)
ORDER BY p.policy_id;

-- 6. Average premium by customer age band
WITH CustomerAge AS (
    SELECT
        customer_id,
        DATEDIFF(YEAR, birth_date, @as_of)
        - CASE
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, birth_date, @as_of), birth_date) > @as_of
            THEN 1 ELSE 0
          END AS age_years
    FROM Customer
),
PolicyAgeBand AS (
    SELECT
        p.annual_premium,
        CASE
            WHEN ca.age_years < 30 THEN '18-29'
            WHEN ca.age_years < 45 THEN '30-44'
            WHEN ca.age_years < 60 THEN '45-59'
            ELSE '60+'
        END AS age_band
    FROM Policy p
    JOIN CustomerAge ca ON ca.customer_id = p.customer_id
)
SELECT age_band, CAST(AVG(annual_premium) AS DECIMAL(10, 2)) AS average_premium
FROM PolicyAgeBand
GROUP BY age_band
ORDER BY age_band;

-- 7. Monthly new policies
SELECT
    DATEFROMPARTS(YEAR(start_date), MONTH(start_date), 1) AS policy_month,
    COUNT(*) AS new_policy_count
FROM Policy
GROUP BY DATEFROMPARTS(YEAR(start_date), MONTH(start_date), 1)
ORDER BY policy_month;

-- 8. Top five agents by policy premium
SELECT TOP (5)
    a.agent_id,
    a.agent_name,
    SUM(p.annual_premium) AS premium_total
FROM Agent a
JOIN Policy p ON p.agent_id = a.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY premium_total DESC, a.agent_id;

-- 9. Masked policy number and policy age band
WITH PolicyAge AS (
    SELECT
        policy_id,
        policy_number,
        end_date,
        DATEDIFF(YEAR, start_date, @as_of)
        - CASE
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, start_date, @as_of), start_date) > @as_of
            THEN 1 ELSE 0
          END AS age_years
    FROM Policy
)
SELECT
    policy_id,
    CONCAT(
        LEFT(policy_number, 2),
        REPLICATE('*', CASE WHEN LEN(policy_number) > 4 THEN LEN(policy_number) - 4 ELSE 0 END),
        RIGHT(policy_number, 2)
    ) AS masked_policy_number,
    CASE
        WHEN age_years < 2 THEN '0-1 years'
        WHEN age_years < 5 THEN '2-4 years'
        ELSE '5+ years'
    END AS policy_age_band,
    DATEDIFF(DAY, @as_of, end_date) AS days_to_expiry,
    DATEADD(DAY, 30, @as_of) AS renewal_check_date
FROM PolicyAge
ORDER BY policy_id;
GO
