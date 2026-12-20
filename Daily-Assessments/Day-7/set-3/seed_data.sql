USE RetailReturnsDB;
GO

INSERT INTO Customer VALUES
(1, 'Asha Rao'), (2, 'Ben Das'), (3, 'Cia Sen'),
(4, 'Dev Roy'), (5, 'Ena Paul');

INSERT INTO Product VALUES
(1, 'Kettle'), (2, 'Mug'), (3, 'Lamp'), (4, 'Book'), (5, 'Cable');

INSERT INTO ProductSales VALUES
(1, 100), (2, 50), (3, 20), (4, 100), (5, 50);

INSERT INTO Store VALUES
(1, 'East Mall', 'R1'),
(2, 'West Mall', 'R1'),
(3, 'North Plaza', 'R2'),
(4, 'South Plaza', 'R2');

INSERT INTO Employee VALUES
(1, 'Mira Shah', 1, NULL),
(2, 'Noah Patel', 1, 1),
(3, 'Omar Reed', 2, 1),
(4, 'Pia Cole', 3, 3);

INSERT INTO ReturnHeader VALUES
(501, 1, 1, 2, '2026-11-01'),
(502, 1, 1, 2, '2026-11-02'),
(503, 2, 2, 3, '2026-11-03'),
(504, 3, 3, 4, '2026-11-04'),
(505, 2, 4, 3, '2026-11-05'),
(506, 4, 2, 3, '2026-11-06');

INSERT INTO ReturnItem VALUES
(501, 1, 10, 10.00),
(502, 2, 2, 5.00),
(503, 3, 4, 20.00),
(504, 1, 5, 10.00),
(505, 4, 2, 10.00),
(506, 1, 5, 10.00);

INSERT INTO Refund VALUES
(6001, 501, 100.00, '2026-11-02'),
(6002, 503, 80.00, '2026-11-04'),
(6003, 504, 50.00, '2026-11-05'),
(6004, 505, 20.00, '2026-11-06'),
(6005, 506, 50.00, '2026-11-07'),
(6006, NULL, 15.00, '2026-11-08');
GO
