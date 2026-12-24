USE BankBalanceGuardDB;
GO

INSERT INTO AccountTransaction
(transaction_id, account_id, amount, transaction_type)
VALUES
(1003, 3, 25.00, 'DEPOSIT');

UPDATE AccountTransaction
SET amount = -35.00
WHERE transaction_id = 1003;

DELETE FROM AccountTransaction
WHERE transaction_id = 1003;

SELECT audit_id, transaction_id, action_type, old_amount, new_amount
FROM AccountTransactionAudit
ORDER BY audit_id;

BEGIN TRY
    UPDATE dbo.vw_Accounts
    SET balance = CASE account_id
        WHEN 1 THEN 450.00
        WHEN 2 THEN 250.00
        WHEN 3 THEN 200.00
        WHEN 4 THEN 350.00
        WHEN 5 THEN -10.00
    END
    WHERE account_id BETWEEN 1 AND 5;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS batch_update_result;
END CATCH;

SELECT account_id, balance
FROM Account
WHERE account_id BETWEEN 1 AND 5
ORDER BY account_id;
GO
