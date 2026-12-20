USE RetailReturnsDB;
GO

-- 1. Products with a return rate above 10 percent
WITH ProductReturns AS (
    SELECT product_id, SUM(quantity) AS units_returned
    FROM ReturnItem
    GROUP BY product_id
)
SELECT
    p.product_id,
    p.product_name,
    ps.units_sold,
    COALESCE(pr.units_returned, 0) AS units_returned,
    CAST(100.0 * COALESCE(pr.units_returned, 0) / ps.units_sold AS DECIMAL(6, 2))
        AS return_rate_percent
FROM Product p
JOIN ProductSales ps ON ps.product_id = p.product_id
LEFT JOIN ProductReturns pr ON pr.product_id = p.product_id
WHERE 100.0 * COALESCE(pr.units_returned, 0) / ps.units_sold > 10
ORDER BY p.product_id;

-- 2. Customers with a return that has no refund
SELECT DISTINCT c.customer_id, c.customer_name
FROM Customer c
JOIN ReturnHeader rh ON rh.customer_id = c.customer_id
WHERE NOT EXISTS (
    SELECT 1 FROM Refund r WHERE r.return_id = rh.return_id
)
ORDER BY c.customer_id;

-- 3. Stores by total refund value
SELECT s.store_id, s.store_name, COALESCE(SUM(r.refund_amount), 0) AS refund_total
FROM Store s
LEFT JOIN ReturnHeader rh ON rh.store_id = s.store_id
LEFT JOIN Refund r ON r.return_id = rh.return_id
GROUP BY s.store_id, s.store_name
ORDER BY refund_total DESC, s.store_id;

-- 4. Employees and their managers
SELECT
    e.employee_name,
    s.store_name,
    manager.employee_name AS manager_name
FROM Employee e
JOIN Store s ON s.store_id = e.store_id
LEFT JOIN Employee manager ON manager.employee_id = e.manager_id
ORDER BY e.employee_id;

-- 5. Returns with customer and store
SELECT rh.return_id, c.customer_name, s.store_name, rh.return_date
FROM ReturnHeader rh
INNER JOIN Customer c ON c.customer_id = rh.customer_id
INNER JOIN Store s ON s.store_id = rh.store_id
ORDER BY rh.return_id;

-- 6. Return rates for every product
WITH ProductReturns AS (
    SELECT product_id, SUM(quantity) AS units_returned
    FROM ReturnItem
    GROUP BY product_id
)
SELECT
    p.product_id,
    p.product_name,
    CAST(100.0 * COALESCE(pr.units_returned, 0) / ps.units_sold AS DECIMAL(6, 2))
        AS return_rate_percent
FROM Product p
JOIN ProductSales ps ON ps.product_id = p.product_id
LEFT JOIN ProductReturns pr ON pr.product_id = p.product_id
ORDER BY p.product_id;

-- 7. Refund totals per store, including stores with none
SELECT s.store_id, s.store_name, COALESCE(SUM(r.refund_amount), 0) AS refund_total
FROM Store s
LEFT JOIN ReturnHeader rh ON rh.store_id = s.store_id
LEFT JOIN Refund r ON r.return_id = rh.return_id
GROUP BY s.store_id, s.store_name
ORDER BY s.store_id;

-- 8. Return records and their refund, if present
SELECT rh.return_id, c.customer_name, r.refund_amount
FROM ReturnHeader rh
JOIN Customer c ON c.customer_id = rh.customer_id
LEFT JOIN Refund r ON r.return_id = rh.return_id
ORDER BY rh.return_id;

-- 9. Products with no returns
SELECT p.product_id, p.product_name
FROM Product p
WHERE NOT EXISTS (
    SELECT 1 FROM ReturnItem ri WHERE ri.product_id = p.product_id
)
ORDER BY p.product_id;

-- 10. Return counts per customer, including customers with none
SELECT c.customer_id, c.customer_name, COUNT(rh.return_id) AS return_count
FROM Customer c
LEFT JOIN ReturnHeader rh ON rh.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

-- 11. NOT IN pitfall: the NULL refund return_id prevents matching rows
SELECT rh.return_id
FROM ReturnHeader rh
WHERE rh.return_id NOT IN (SELECT r.return_id FROM Refund r)
ORDER BY rh.return_id;

-- 12. Correct no-refund return list
SELECT rh.return_id
FROM ReturnHeader rh
WHERE NOT EXISTS (
    SELECT 1 FROM Refund r WHERE r.return_id = rh.return_id
)
ORDER BY rh.return_id;

-- 13. Compare each store with other stores in its region using ANY and ALL
WITH StoreRefunds AS (
    SELECT s.store_id, s.store_name, s.region,
           COALESCE(SUM(r.refund_amount), 0) AS refund_total
    FROM Store s
    LEFT JOIN ReturnHeader rh ON rh.store_id = s.store_id
    LEFT JOIN Refund r ON r.return_id = rh.return_id
    GROUP BY s.store_id, s.store_name, s.region
)
SELECT
    current_store.store_id,
    current_store.store_name,
    current_store.region,
    current_store.refund_total,
    CASE WHEN current_store.refund_total > ANY (
        SELECT other_store.refund_total
        FROM StoreRefunds other_store
        WHERE other_store.region = current_store.region
          AND other_store.store_id <> current_store.store_id
    ) THEN 'YES' ELSE 'NO' END AS greater_than_any_peer,
    CASE WHEN current_store.refund_total > ALL (
        SELECT other_store.refund_total
        FROM StoreRefunds other_store
        WHERE other_store.region = current_store.region
          AND other_store.store_id <> current_store.store_id
    ) THEN 'YES' ELSE 'NO' END AS greater_than_all_peers
FROM StoreRefunds current_store
ORDER BY current_store.store_id;

-- 14. Nested query: products above the average product return rate
WITH ProductReturnRate AS (
    SELECT
        p.product_id,
        p.product_name,
        100.0 * COALESCE(SUM(ri.quantity), 0) / ps.units_sold AS return_rate
    FROM Product p
    JOIN ProductSales ps ON ps.product_id = p.product_id
    LEFT JOIN ReturnItem ri ON ri.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, ps.units_sold
)
SELECT product_id, product_name, CAST(return_rate AS DECIMAL(6, 2)) AS return_rate_percent
FROM ProductReturnRate
WHERE return_rate > (SELECT AVG(return_rate) FROM ProductReturnRate)
ORDER BY product_id;

-- 15. Nested query: customers above average total refunds
WITH CustomerRefunds AS (
    SELECT c.customer_id, c.customer_name,
           COALESCE(SUM(r.refund_amount), 0) AS refund_total
    FROM Customer c
    LEFT JOIN ReturnHeader rh ON rh.customer_id = c.customer_id
    LEFT JOIN Refund r ON r.return_id = rh.return_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT customer_id, customer_name, refund_total
FROM CustomerRefunds
WHERE refund_total > (SELECT AVG(refund_total) FROM CustomerRefunds)
ORDER BY customer_id;

-- 16. Products that appear in at least one return
SELECT p.product_id, p.product_name
FROM Product p
WHERE p.product_id IN (
    SELECT ri.product_id FROM ReturnItem ri
)
ORDER BY p.product_id;
GO
