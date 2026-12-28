use cyber_sentinal;
INSERT INTO Client (companyName) VALUES
('Acme Bank'),
('Zenith Retail'),
('Orion Health');

INSERT INTO LogSource (ClientId, SourceName, SourceType, Status) VALUES
(1, 'Acme-Firewall-01', 'Firewall',    'Active'),
(1, 'Acme-AuthServer',  'Server',      'Active'),
(2, 'Zenith-WebApp',    'Application', 'Active'),
(3, 'Orion-DBServer',   'Database',    'Inactive');

INSERT INTO Analyst (FirstName, LastName, Email) VALUES
('Anita', 'Kumar', 'anita@example.com'),
('Rahul', 'Nair',  'rahul@example.com'),
('Sara',  'Iqbal', 'sara@example.com');

INSERT INTO CorrelationRule (RuleName, PatternDescription, WindowSeconds, Active) VALUES
('Brute Force Login', '3 or more failed logins from one source', 60, 1),
('Port Scan',         'Many ports probed on one source',         30, 1),
('SQL Injection',     'Suspicious SQL text in web requests',    120, 0);

INSERT INTO SecurityEvent (SourceID, EventType, Severity, RawMessage, OccurredAt) VALUES
(2, 'LoginFailed',  'Medium', 'Failed login for user admin',    '2026-12-20 10:15:01.100000'),
(2, 'LoginFailed',  'Medium', 'Failed login for user admin',    '2026-12-20 10:15:12.250000'),
(2, 'LoginFailed',  'Medium', 'Failed login for user admin',    '2026-12-20 10:15:30.500000'),
(2, 'LoginSuccess', 'Low',    'Successful login for user admin','2026-12-20 10:15:45.000000'),
(1, 'PortScan',     'High',   'Multiple ports probed',          '2026-12-21 14:02:10.123456'),
(3, 'SQLInjection', 'High',   'Suspicious query in login form', '2026-12-22 09:30:00.000000');

INSERT INTO Incident (ClientID, RuleID, Severity, RaisedAt, Status, AssignedAnalystID) VALUES
(1, 1, 'High',     '2026-12-20 10:15:31.000000', 'Closed',     1),
(1, 2, 'High',     '2026-12-21 14:02:15.000000', 'InProgress', 2),
(2, 3, 'Critical', '2026-12-22 09:30:05.000000', 'Open',       NULL);