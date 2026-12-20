USE RetailReservationDB;
GO

INSERT INTO Customer VALUES
(1, 'Asha Rao'), (2, 'Ben Das');

INSERT INTO Product VALUES
(1, 'Widget', 'Electronics', 10, 25.00),
(2, 'Cable', 'Electronics', 5, 10.00),
(3, 'Headphones', 'Electronics', 20, 40.00),
(4, 'Chair', 'Home', 12, 80.00),
(5, 'Lamp', 'Home', 7, 20.00),
(6, 'Rug', 'Home', 9, 60.00),
(7, 'Vase', 'Home', 20, 15.00);

INSERT INTO Orders (customer_id, order_date, order_status) VALUES
(1, '2026-10-05', 'PAID'),
(1, '2026-11-10', 'PAID'),
(2, '2026-11-20', 'PAID'),
(2, '2026-12-01', 'PAID');

INSERT INTO OrderLine VALUES
(1, 1, 2, 25.00),
(1, 2, 3, 10.00),
(1, 4, 1, 80.00),
(1, 5, 2, 20.00),
(2, 1, 1, 25.00),
(2, 3, 2, 40.00),
(2, 4, 1, 80.00),
(2, 6, 1, 60.00),
(3, 1, 3, 25.00),
(3, 2, 1, 10.00),
(3, 5, 1, 20.00),
(3, 7, 2, 15.00),
(4, 3, 1, 40.00),
(4, 4, 2, 80.00),
(4, 6, 1, 60.00);
GO
