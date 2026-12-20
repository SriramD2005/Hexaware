USE BankFundsDB;
GO

DECLARE @MonthStart DATE = '2026-12-01';
DECLARE @NextMonth DATE = DATEADD(MONTH, 1, @MonthStart);

WITH StatementRows AS (
    SELECT
        transaction_id,
        account_id,
        transaction_date,
        transaction_type,
        amount,
        balance_after,
        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS row_number,
        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_balance
    FROM AccountTransaction
)
SELECT
    account_id,
    row_number,
    transaction_id,
    transaction_date,
    transaction_type,
    amount,
    previous_balance,
    balance_after
FROM StatementRows
WHERE transaction_date >= @MonthStart
  AND transaction_date < @NextMonth
ORDER BY account_id, transaction_date, transaction_id;
GO
