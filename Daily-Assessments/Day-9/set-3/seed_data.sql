USE TelecomBalanceDB;
GO

INSERT INTO Subscriber
(subscriber_id, subscriber_name, subscriber_type, balance, validity_date)
VALUES
(1, 'Asha Rao', 'PREPAID', 35.00, DATEADD(DAY, 10, CAST(SYSUTCDATETIME() AS DATE))),
(2, 'Ben Das', 'PREPAID', 80.00, DATEADD(DAY, 25, CAST(SYSUTCDATETIME() AS DATE))),
(3, 'Cia Sen', 'POSTPAID', 200.00, DATEADD(DAY, 30, CAST(SYSUTCDATETIME() AS DATE))),
(4, 'Dev Roy', 'PREPAID', 45.00, DATEADD(DAY, 5, CAST(SYSUTCDATETIME() AS DATE)));

INSERT INTO RechargePlan (plan_id, plan_name, amount, validity_days) VALUES
(1, 'Basic', 100.00, 28),
(2, 'Smart', 199.00, 56),
(3, 'Power', 299.00, 84);

INSERT INTO RechargeHistory (subscriber_id, plan_id, recharge_date, amount) VALUES
(1, 1, DATEADD(DAY, -15, SYSUTCDATETIME()), 100.00),
(1, 2, DATEADD(DAY, -3, SYSUTCDATETIME()), 199.00),
(2, 1, DATEADD(DAY, -8, SYSUTCDATETIME()), 100.00),
(4, 3, DATEADD(DAY, -20, SYSUTCDATETIME()), 299.00);
GO
