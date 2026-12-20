USE BankLoanPortfolioDB;
GO

DECLARE @as_of DATE = '2026-12-20';
DECLARE @repayment_cutoff DATE = DATEADD(DAY, -60, @as_of);

-- 1. Loans overdue by more than three instalments
SELECT
    l.loan_id,
    c.customer_name,
    l.installments_overdue,
    l.loan_amount
FROM Loan l
INNER JOIN Customer c ON c.customer_id = l.customer_id
WHERE l.installments_overdue > 3
ORDER BY l.loan_id;

-- 2. Customers with loans in more than one branch
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM Customer c
JOIN Loan l ON l.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1
ORDER BY c.customer_id;

-- 3. Guarantors who are also borrowers
SELECT DISTINCT
    guarantor.customer_id,
    guarantor.customer_name
FROM LoanGuarantor lg
JOIN Customer guarantor ON guarantor.customer_id = lg.guarantor_customer_id
JOIN Loan borrower_loan ON borrower_loan.customer_id = guarantor.customer_id
ORDER BY guarantor.customer_id;

-- 4. Branches with no loans
SELECT b.branch_id, b.branch_name
FROM Branch b
LEFT JOIN Loan l ON l.branch_id = b.branch_id
WHERE l.loan_id IS NULL
ORDER BY b.branch_id;

-- 5. Loans with borrower and branch
SELECT l.loan_id, c.customer_name, b.branch_name, l.loan_amount
FROM Loan l
INNER JOIN Customer c ON c.customer_id = l.customer_id
INNER JOIN Branch b ON b.branch_id = l.branch_id
ORDER BY l.loan_id;

-- 6. Repayment totals by loan
SELECT l.loan_id, COALESCE(SUM(r.amount), 0) AS repaid_amount
FROM Loan l
LEFT JOIN Repayment r ON r.loan_id = l.loan_id
GROUP BY l.loan_id
ORDER BY l.loan_id;

-- 7. Branch loan counts, including empty branches
SELECT b.branch_id, b.branch_name, COUNT(l.loan_id) AS loan_count
FROM Branch b
LEFT JOIN Loan l ON l.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY b.branch_id;

-- 8. Customers with loans but no repayment in the last 60 days
SELECT c.customer_id, c.customer_name
FROM Customer c
WHERE EXISTS (
    SELECT 1 FROM Loan l WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM Loan l
    JOIN Repayment r ON r.loan_id = l.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.paid_date >= @repayment_cutoff
)
ORDER BY c.customer_id;

-- 9. Correlated subquery: exposure above the customer's branch average
WITH CustomerExposure AS (
    SELECT branch_id, customer_id, SUM(loan_amount) AS total_exposure
    FROM Loan
    GROUP BY branch_id, customer_id
)
SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name,
    ce.total_exposure
FROM CustomerExposure ce
JOIN Customer c ON c.customer_id = ce.customer_id
JOIN Branch b ON b.branch_id = ce.branch_id
WHERE ce.total_exposure > (
    SELECT AVG(other_exposure.total_exposure)
    FROM CustomerExposure other_exposure
    WHERE other_exposure.branch_id = ce.branch_id
)
ORDER BY ce.branch_id, c.customer_id;

-- 10. Branches whose highest loan exceeds the average branch maximum
WITH BranchMaximum AS (
    SELECT branch_id, MAX(loan_amount) AS maximum_loan
    FROM Loan
    GROUP BY branch_id
)
SELECT b.branch_id, b.branch_name, bm.maximum_loan
FROM BranchMaximum bm
JOIN Branch b ON b.branch_id = bm.branch_id
WHERE bm.maximum_loan > (SELECT AVG(maximum_loan) FROM BranchMaximum)
ORDER BY b.branch_id;

-- 11. Uncorrelated derived-table form of the branch-average exposure query
WITH CustomerExposure AS (
    SELECT branch_id, customer_id, SUM(loan_amount) AS total_exposure
    FROM Loan
    GROUP BY branch_id, customer_id
)
SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name,
    ce.total_exposure,
    ba.average_exposure
FROM CustomerExposure ce
JOIN (
    SELECT branch_id, AVG(total_exposure) AS average_exposure
    FROM CustomerExposure
    GROUP BY branch_id
) ba ON ba.branch_id = ce.branch_id
JOIN Customer c ON c.customer_id = ce.customer_id
JOIN Branch b ON b.branch_id = ce.branch_id
WHERE ce.total_exposure > ba.average_exposure
ORDER BY ce.branch_id, c.customer_id;
GO
