USE InsurancePremiumDB;
GO

INSERT INTO Customer (customer_id, customer_name, email) VALUES
(1, 'Asha Rao', 'asha@example.com'),
(2, 'Ben Das', 'ben@example.com'),
(3, 'Cia Sen', 'cia@example.com');

INSERT INTO Agent (agent_id, agent_name) VALUES
(10, 'Dev Roy'),
(11, 'Ena Paul');

INSERT INTO Policy
(policy_id, policy_number, customer_id, agent_id, policy_status, renewal_date, base_premium, premium_amount)
VALUES
(101, 'POL-101', 1, 10, 'ACTIVE', DATEADD(DAY, 20, CAST(SYSUTCDATETIME() AS DATE)), 12000.00, 12000.00),
(102, 'POL-102', 2, 10, 'ACTIVE', DATEADD(DAY, 45, CAST(SYSUTCDATETIME() AS DATE)), 18000.00, 18000.00),
(103, 'POL-103', 3, 11, 'LAPSED', DATEADD(DAY, -20, CAST(SYSUTCDATETIME() AS DATE)), 9000.00, 9000.00);

INSERT INTO Claim (claim_id, policy_id, claim_status) VALUES
(1, 101, 'SETTLED'),
(2, 103, 'PENDING');
GO
