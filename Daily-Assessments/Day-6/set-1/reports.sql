USE RetailSalesReportingDB;
GO

-- 1. Top five products by revenue
SELECT TOP (5)
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM Product p
JOIN OrderItems oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC, p.product_id;

-- 2. Month-wise sales
SELECT
    DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1) AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS sales
FROM Orders o
JOIN OrderItems oi ON oi.order_id = o.order_id
GROUP BY DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1)
ORDER BY sales_month;

-- 3. Customers with more than three orders
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM Customer c
JOIN Orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3
ORDER BY c.customer_id;

-- 4. Average basket value per city
WITH OrderTotals AS (
    SELECT
        o.order_id,
        c.city,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM Orders o
    JOIN Customer c ON c.customer_id = o.customer_id
    JOIN OrderItems oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, c.city
)
SELECT city, CAST(AVG(order_total) AS DECIMAL(10, 2)) AS average_basket
FROM OrderTotals
GROUP BY city
ORDER BY city;

-- 5. Orders without a payment
SELECT o.order_id, o.customer_id, o.order_date
FROM Orders o
LEFT JOIN Payments p ON p.order_id = o.order_id
WHERE p.payment_id IS NULL
ORDER BY o.order_id;

-- 6. Customers with no orders
SELECT c.customer_id, c.customer_name, c.city
FROM Customer c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- 7. Product-category revenue share
WITH CategoryRevenue AS (
    SELECT
        p.category,
        SUM(COALESCE(oi.quantity * oi.unit_price, 0)) AS revenue
    FROM Product p
    LEFT JOIN OrderItems oi ON oi.product_id = p.product_id
    GROUP BY p.category
)
SELECT
    category,
    revenue,
    CAST(ROUND(100.0 * revenue / NULLIF(SUM(revenue) OVER (), 0), 2)
        AS DECIMAL(6, 2)) AS revenue_share_percent
FROM CategoryRevenue
ORDER BY category;

-- 8. Day with the highest sales
WITH DailySales AS (
    SELECT
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS sales
    FROM Orders o
    JOIN OrderItems oi ON oi.order_id = o.order_id
    GROUP BY o.order_date
)
SELECT TOP (1) WITH TIES order_date, sales
FROM DailySales
ORDER BY sales DESC;

-- 9. Customer-friendly order line
WITH OrderTotals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM Orders o
    JOIN OrderItems oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT TOP (1)
    CONCAT(
        UPPER(c.customer_name), ' | ',
        FORMAT(o.order_date, 'dd MMM yyyy', 'en-US'), ' | ',
        FORMAT(ROUND(o.order_total, 2), 'C2', 'en-US')
    ) AS customer_output,
    DATEDIFF(DAY, c.signup_date, o.order_date) AS days_since_signup
FROM OrderTotals o
JOIN Customer c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- 10. NULL behavior in counts and average payment
SELECT
    c.city,
    COUNT(*) AS joined_rows,
    COUNT(o.order_id) AS order_count,
    COUNT(p.payment_id) AS payment_count,
    COUNT(p.amount) AS nonnull_payment_amounts,
    AVG(p.amount) AS average_payment
FROM Customer c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
LEFT JOIN Payments p ON p.order_id = o.order_id
GROUP BY c.city
ORDER BY c.city;
GO
