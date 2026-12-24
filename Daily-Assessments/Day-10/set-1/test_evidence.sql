USE RetailPriceAuditDB;
GO

UPDATE Product
SET product_price = 60.00
WHERE product_id = 101;

SELECT product_id, old_price, new_price, changed_by, changed_at
FROM PriceAudit
ORDER BY audit_id;

UPDATE Product
SET product_price = product_price + 5.00
WHERE product_id IN (102, 103);

SELECT product_id, old_price, new_price, changed_by, changed_at
FROM PriceAudit
ORDER BY audit_id;

UPDATE Product
SET product_price = 20.00
WHERE product_id = 102;

SELECT product_id, product_price
FROM Product
WHERE product_id = 102;

SELECT product_id, attempted_price, attempted_by, attempted_at
FROM RejectedPriceAttempt
ORDER BY attempt_id;
GO
