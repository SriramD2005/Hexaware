USE RetailReservationDB;
GO

-- Products with stock below their category average
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.stock,
    CAST((
        SELECT AVG(CAST(category_product.stock AS DECIMAL(10, 2)))
        FROM Product category_product
        WHERE category_product.category = p.category
    ) AS DECIMAL(10, 2)) AS category_average_stock
FROM Product p
WHERE p.stock < (
    SELECT AVG(CAST(category_product.stock AS DECIMAL(10, 2)))
    FROM Product category_product
    WHERE category_product.category = p.category
)
ORDER BY p.product_id;

-- Top three products by paid sales in each category
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(ol.quantity * ol.unit_price) AS sales_revenue
    FROM Product p
    JOIN OrderLine ol ON ol.product_id = p.product_id
    JOIN Orders o ON o.order_id = ol.order_id
    WHERE o.order_status = 'PAID'
    GROUP BY p.product_id, p.product_name, p.category
),
RankedProducts AS (
    SELECT
        product_id,
        product_name,
        category,
        sales_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY sales_revenue DESC, product_id
        ) AS category_rank
    FROM ProductSales
)
SELECT category, category_rank, product_id, product_name, sales_revenue
FROM RankedProducts
WHERE category_rank <= 3
ORDER BY category, category_rank;

-- Month-on-month sales with previous and following month values
WITH Months AS (
    SELECT DISTINCT DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS month_start
    FROM Orders
    WHERE order_status = 'PAID'
),
MonthlySales AS (
    SELECT
        p.product_id,
        p.product_name,
        m.month_start,
        COALESCE(SUM(ol.quantity * ol.unit_price), 0) AS month_sales
    FROM Product p
    CROSS JOIN Months m
    LEFT JOIN Orders o
        ON o.order_status = 'PAID'
       AND o.order_date >= m.month_start
       AND o.order_date < DATEADD(MONTH, 1, m.month_start)
    LEFT JOIN OrderLine ol
        ON ol.order_id = o.order_id
       AND ol.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, m.month_start
),
SalesWithNeighbors AS (
    SELECT
        product_id,
        product_name,
        month_start,
        month_sales,
        LAG(month_sales) OVER (
            PARTITION BY product_id ORDER BY month_start
        ) AS previous_month_sales,
        LEAD(month_sales) OVER (
            PARTITION BY product_id ORDER BY month_start
        ) AS next_month_sales
    FROM MonthlySales
)
SELECT
    product_id,
    product_name,
    month_start,
    previous_month_sales,
    month_sales,
    month_sales - previous_month_sales AS month_change,
    next_month_sales
FROM SalesWithNeighbors
ORDER BY product_id, month_start;
GO
