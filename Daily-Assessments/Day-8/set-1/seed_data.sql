USE BankFundsDB;
GO

INSERT INTO Account VALUES
(101, 'Asha Rao', 5000.00, 'ACTIVE'),
(102, 'Ben Das', 2500.00, 'ACTIVE'),
(103, 'Cia Sen', 1000.00, 'FROZEN');

INSERT INTO AccountTransaction
    (account_id, transaction_date, transaction_type, amount, balance_after, transfer_id)
VALUES
(101, '2026-11-30T09:00:00', 'Opening', 5000.00, 5000.00, NULL),
(101, '2026-12-02T10:00:00', 'Purchase', -200.00, 4800.00, NULL),
(101, '2026-12-05T11:00:00', 'Deposit', 200.00, 5000.00, NULL),
(102, '2026-11-30T09:00:00', 'Opening', 2500.00, 2500.00, NULL);
GO
