USE TelecomBalanceDB;
GO

CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers AS
SELECT
    subscriber_id,
    subscriber_name,
    balance,
    validity_date
FROM Subscriber
WHERE subscriber_type = 'PREPAID';
GO

CREATE OR ALTER VIEW dbo.vw_recharge_summary AS
SELECT
    s.subscriber_id,
    s.subscriber_name,
    COUNT(r.recharge_id) AS recharge_count,
    SUM(r.amount) AS total_recharged,
    MAX(r.recharge_date) AS last_recharge_date
FROM Subscriber s
LEFT JOIN RechargeHistory r ON r.subscriber_id = s.subscriber_id
WHERE s.subscriber_type = 'PREPAID'
GROUP BY s.subscriber_id, s.subscriber_name;
GO

CREATE OR ALTER VIEW dbo.vw_postpaid_hidden AS
SELECT
    subscriber_id,
    subscriber_name,
    validity_date
FROM Subscriber
WHERE subscriber_type = 'PREPAID';
GO

SELECT * FROM dbo.vw_prepaid_subscribers;
SELECT * FROM dbo.vw_recharge_summary;
GO
