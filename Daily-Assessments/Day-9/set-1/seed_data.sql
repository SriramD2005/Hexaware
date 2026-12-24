USE RetailFulfilmentDB;
GO

INSERT INTO Customer (customer_id, customer_name) VALUES
(1, 'Asha Rao'),
(2, 'Ben Das'),
(3, 'Cia Sen');

INSERT INTO Product
(product_id, product_name, cost_price, selling_price, supplier_name, stock_quantity, reorder_level)
VALUES
(101, 'Rice', 40.00, 55.00, 'Metro Foods', 15, 20),
(102, 'Milk', 25.00, 32.00, 'Fresh Dairy', 50, 15),
(103, 'Oil', 150.00, 180.00, 'Gold Oils', 8, 12),
(104, 'Soap', 30.00, 42.00, 'Clean Care', 35, 10);

INSERT INTO [Order] (order_number, customer_id, order_date, order_status) VALUES
('ORD-1001', 1, DATEADD(DAY, -5, SYSUTCDATETIME()), 'PENDING'),
('ORD-1002', 2, DATEADD(DAY, -2, SYSUTCDATETIME()), 'PENDING'),
('ORD-1003', 3, DATEADD(DAY, -1, SYSUTCDATETIME()), 'COMPLETED');

INSERT INTO OrderLine (order_id, product_id, quantity, line_price) VALUES
(1, 101, 2, 55.00),
(1, 102, 3, 32.00),
(2, 103, 1, 180.00),
(3, 104, 2, 42.00);
GO
