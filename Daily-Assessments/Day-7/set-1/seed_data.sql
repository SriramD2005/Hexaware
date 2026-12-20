USE LogisticsShipmentDB;
GO

INSERT INTO Hub VALUES
(1, 'Central'), (2, 'North'), (3, 'East'), (4, 'South'), (5, 'West');

INSERT INTO Customer VALUES
(1, 'Asha Rao'), (2, 'Ben Das'), (3, 'Cia Sen');

INSERT INTO Carrier VALUES
(1, 'FastWay'), (2, 'CargoJet'), (3, 'LocalEx');

INSERT INTO Employee VALUES
(1, 'Mohan Iyer', 1, NULL),
(2, 'Nila Roy', 2, 1),
(3, 'Om Shah', 3, 1),
(4, 'Pia Das', 4, 2);

INSERT INTO Shipment VALUES
(1001, 1, 1, 1, 2, '2026-12-01', '2026-12-04', 40.00),
(1002, 1, 1, 2, 3, '2026-12-02', '2026-12-02', 35.00),
(1003, 1, 2, 3, 4, '2026-12-03', '2026-12-08', 80.00),
(1004, 1, 2, 4, 1, '2026-12-04', '2026-12-07', 50.00),
(1005, 2, 1, 1, 3, '2026-12-05', '2026-12-09', 60.00),
(1006, 2, 2, 2, 4, '2026-12-06', '2026-12-06', 70.00),
(1007, 2, 1, 3, 2, '2026-12-07', NULL, 25.00),
(1008, 1, 2, 1, 5, '2026-12-08', '2026-12-08', 30.00);

INSERT INTO DeliveryEvent VALUES
(1, 1001, 'Picked up', '2026-12-01T08:00:00'),
(2, 1001, 'Delivered', '2026-12-04T10:00:00'),
(3, 1002, 'Delivered', '2026-12-02T13:00:00'),
(4, 1003, 'In transit', '2026-12-06T09:00:00'),
(5, 1003, 'Delivered', '2026-12-08T11:00:00'),
(6, 1005, 'Delivered', '2026-12-09T15:00:00');
GO
