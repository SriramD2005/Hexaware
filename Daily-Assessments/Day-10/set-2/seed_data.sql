USE BankBalanceGuardDB;
GO

INSERT INTO Account (account_id, account_name, account_type, balance) VALUES
(1, 'Asha Rao', 'SAVINGS', 500.00),
(2, 'Ben Das', 'SAVINGS', 300.00),
(3, 'Cia Sen', 'SAVINGS', 250.00),
(4, 'Dev Roy', 'SAVINGS', 400.00),
(5, 'Ena Paul', 'SAVINGS', 150.00),
(6, 'Farah Ali', 'CURRENT', 1000.00);

INSERT INTO AccountTransaction
(transaction_id, account_id, amount, transaction_type)
VALUES
(1001, 1, 50.00, 'DEPOSIT'),
(1002, 2, -20.00, 'WITHDRAWAL');
GO
