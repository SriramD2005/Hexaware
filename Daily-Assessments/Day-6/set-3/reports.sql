USE TelecomReportingDB;
GO

DECLARE @as_of DATE = '2026-12-20';

-- 1. Total call minutes per plan
SELECT
    p.plan_name,
    CAST(SUM(cr.duration_seconds) / 60.0 AS DECIMAL(10, 2)) AS total_call_minutes
FROM Plan p
JOIN Subscriber s ON s.plan_id = p.plan_id
JOIN CallRecord cr ON cr.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY p.plan_name;

-- 2. Subscribers exceeding their data limit
WITH SubscriberUsage AS (
    SELECT subscriber_id, SUM(data_mb) AS total_data_mb
    FROM CallRecord
    GROUP BY subscriber_id
)
SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    u.total_data_mb,
    p.data_limit_mb
FROM SubscriberUsage u
JOIN Subscriber s ON s.subscriber_id = u.subscriber_id
JOIN Plan p ON p.plan_id = s.plan_id
WHERE u.total_data_mb > p.data_limit_mb
ORDER BY s.subscriber_id;

-- 3. Month-wise invoice revenue
SELECT
    DATEFROMPARTS(YEAR(billing_month), MONTH(billing_month), 1) AS revenue_month,
    SUM(amount) AS revenue
FROM Invoice
GROUP BY DATEFROMPARTS(YEAR(billing_month), MONTH(billing_month), 1)
ORDER BY revenue_month;

-- 4. Unpaid invoices overdue by more than 15 days
SELECT
    invoice_id,
    subscriber_id,
    due_date,
    DATEDIFF(DAY, due_date, @as_of) AS days_overdue,
    amount
FROM Invoice
WHERE paid_at IS NULL
  AND due_date < DATEADD(DAY, -15, @as_of)
ORDER BY invoice_id;

-- 5. Subscribers with no usage
SELECT s.subscriber_id, s.subscriber_name
FROM Subscriber s
WHERE NOT EXISTS (
    SELECT 1
    FROM CallRecord cr
    WHERE cr.subscriber_id = s.subscriber_id
)
ORDER BY s.subscriber_id;

-- 6. Average revenue per user by circle
WITH SubscriberRevenue AS (
    SELECT subscriber_id, SUM(amount) AS revenue
    FROM Invoice
    GROUP BY subscriber_id
)
SELECT
    UPPER(s.circle) AS circle,
    CAST(
        SUM(COALESCE(sr.revenue, 0)) / COUNT(*) AS DECIMAL(10, 2)
    ) AS arpu
FROM Subscriber s
LEFT JOIN SubscriberRevenue sr ON sr.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY s.circle;

-- 7. Plan popularity
SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM Plan p
LEFT JOIN Subscriber s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC, p.plan_name;

-- 8. Top ten data consumers
SELECT TOP (10)
    s.subscriber_id,
    s.subscriber_name,
    COALESCE(SUM(cr.data_mb), 0) AS total_data_mb
FROM Subscriber s
LEFT JOIN CallRecord cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_mb DESC, s.subscriber_id;

-- 9. Formatted invoice number and due-date status
SELECT
    CONCAT(
        'INV-',
        RIGHT(CONCAT('000000', CONVERT(VARCHAR(6), invoice_id)), 6)
    ) AS formatted_invoice_number,
    subscriber_id,
    UPPER(
        CASE
            WHEN paid_at IS NOT NULL THEN 'paid'
            WHEN due_date < DATEADD(DAY, -15, @as_of)
                THEN CONCAT('overdue ', DATEDIFF(DAY, due_date, @as_of), ' days')
            WHEN due_date < @as_of
                THEN CONCAT('due ', DATEDIFF(DAY, due_date, @as_of), ' days ago')
            ELSE 'not due'
        END
    ) AS due_date_status,
    due_date,
    amount
FROM Invoice
ORDER BY invoice_id;

-- 10. SUM and AVG with subscribers who have no usage rows
SELECT
    COUNT(*) AS joined_rows,
    COUNT(cr.call_id) AS call_rows,
    COUNT(cr.data_mb) AS nonnull_usage_rows,
    SUM(cr.data_mb) AS total_data_mb,
    AVG(CAST(cr.data_mb AS DECIMAL(10, 2))) AS average_data_mb
FROM Subscriber s
LEFT JOIN CallRecord cr ON cr.subscriber_id = s.subscriber_id;
GO
