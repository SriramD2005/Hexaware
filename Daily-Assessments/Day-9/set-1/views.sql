USE RetailFulfilmentDB;
GO

CREATE OR ALTER VIEW dbo.vw_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.customer_name,
    o.order_date,
    o.order_status,
    ol.order_line_id,
    ol.product_id,
    p.product_name,
    ol.quantity,
    ol.line_price
FROM [Order] o
JOIN Customer c ON c.customer_id = o.customer_id
JOIN OrderLine ol ON ol.order_id = o.order_id
JOIN Product p ON p.product_id = ol.product_id;
GO

CREATE OR ALTER VIEW dbo.vw_low_stock AS
SELECT
    product_id,
    product_name,
    selling_price,
    stock_quantity,
    reorder_level
FROM Product
WHERE stock_quantity < reorder_level
WITH CHECK OPTION;
GO

UPDATE dbo.vw_low_stock
SET stock_quantity = stock_quantity + 1
WHERE product_id = 101;

SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
GO
