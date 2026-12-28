-- E-commerce: queries 1 to 19
USE EcommerceDB;
GO

-- 1. Update refrigerator price to 800
UPDATE products SET price = 800 WHERE name = 'Refrigerator';

-- 2. Remove all cart items for a customer
DECLARE @CustomerID INT = 7;
DELETE FROM cart WHERE customer_id = @CustomerID;

-- 3. Products priced below 100
SELECT * FROM products WHERE price < 100;

-- 4. Products with stock greater than 5
SELECT * FROM products WHERE stockQuantity > 5;

-- 5. Orders with total between 500 and 1000
SELECT * FROM orders WHERE total_price BETWEEN 500 AND 1000;

-- 6. Product names ending with 'r'
SELECT * FROM products WHERE name LIKE '%r';

-- 7. Cart items for customer 5
SELECT c.cart_id, p.name, c.quantity
FROM cart c JOIN products p ON p.product_id = c.product_id
WHERE c.customer_id = 5;

-- 8. Customers who ordered in 2023
SELECT DISTINCT c.customer_id, c.firstName, c.lastName
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_date >= '2023-01-01' AND o.order_date < '2024-01-01';

-- 9. Minimum stock in each category
SELECT category, MIN(stockQuantity) AS minStock
FROM products GROUP BY category;

-- 10. Total spent by each customer
SELECT c.customer_id, c.firstName, COALESCE(SUM(o.total_price), 0) AS totalSpent
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.firstName;

-- 11. Average order amount per customer
SELECT customer_id, AVG(total_price) AS averageAmount
FROM orders GROUP BY customer_id;

-- 12. Number of orders per customer
SELECT c.customer_id, c.firstName, COUNT(o.order_id) AS orderCount
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.firstName;

-- 13. Maximum order amount per customer
SELECT customer_id, MAX(total_price) AS maxAmount
FROM orders GROUP BY customer_id;

-- 14. Customers whose orders total over 1000
SELECT c.customer_id, c.firstName, SUM(o.total_price) AS totalSpent
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.firstName
HAVING SUM(o.total_price) > 1000;

-- 15. Products not in any cart
SELECT * FROM products
WHERE product_id NOT IN (SELECT product_id FROM cart);

-- 16. Customers with no orders
SELECT * FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- 17. Each product's percentage of total revenue
SELECT p.name,
       CAST(COALESCE((SELECT SUM(oi.itemAmount) FROM order_items oi
                      WHERE oi.product_id = p.product_id), 0) * 100.0
            / (SELECT SUM(itemAmount) FROM order_items) AS DECIMAL(5,2)) AS revenuePercent
FROM products p;

-- 18. Low-stock products (10 or fewer)
SELECT * FROM products
WHERE product_id IN (SELECT product_id FROM products WHERE stockQuantity <= 10);

-- 19. Customers with a high-value order (over 1000)
SELECT * FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders WHERE total_price > 1000);