USE BankLoanPortfolioDB;
GO

INSERT INTO Branch VALUES
(1, 'Downtown'), (2, 'Northside'), (3, 'West End');

INSERT INTO Customer VALUES
(1, 'Asha Rao'), (2, 'Ben Das'), (3, 'Cia Sen'),
(4, 'Dev Roy'), (5, 'Ena Paul');

INSERT INTO Loan VALUES
(1001, 1, 1, 100000.00, 4),
(1002, 2, 1, 50000.00, 0),
(1003, 1, 2, 80000.00, 2),
(1004, 3, 2, 120000.00, 5),
(1005, 4, 1, 30000.00, 1);

INSERT INTO Repayment VALUES
(1, 1001, '2026-11-15', 5000.00),
(2, 1001, '2026-12-10', 5000.00),
(3, 1002, '2026-09-01', 2000.00),
(4, 1004, '2026-12-01', 8000.00),
(5, 1005, '2026-07-01', 1500.00);

INSERT INTO LoanGuarantor VALUES
(1001, 2),
(1002, 1),
(1003, 5),
(1004, 2),
(1005, 1);
GO
