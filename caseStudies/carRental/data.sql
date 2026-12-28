-- Car Rental: data (run once after 01)
USE CarRental;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO Vehicle VALUES
(1,'Toyota','Camry',2022,50,'available',4,1450),
(2,'Honda','Civic',2023,45,'available',7,1500),
(3,'Ford','Focus',2022,48,'notAvailable',4,1400),
(4,'Nissan','Altima',2023,52,'available',7,1200),
(5,'Chevrolet','Malibu',2022,47,'available',4,1800),
(6,'Hyundai','Sonata',2023,49,'notAvailable',7,1400),
(7,'BMW','3 Series',2023,60,'available',7,2499),
(8,'Mercedes','C-Class',2022,58,'available',8,2599),
(9,'Audi','A4',2022,55,'notAvailable',4,2500),
(10,'Lexus','ES',2023,54,'available',4,2500);

INSERT INTO Customer VALUES
(1,'John','Doe','johndoe@example.com','555-555-5555'),
(2,'Jane','Smith','janesmith@example.com','555-123-4567'),
(3,'Robert','Johnson','robert@example.com','555-789-1234'),
(4,'Sarah','Brown','sarah@example.com','555-456-7890'),
(5,'David','Lee','david@example.com','555-987-6543'),
(6,'Laura','Hall','laura@example.com','555-234-5678'),
(7,'Michael','Davis','michael@example.com','555-876-5432'),
(8,'Emma','Wilson','emma@example.com','555-432-1098'),
(9,'William','Taylor','william@example.com','555-321-6547'),
(10,'Olivia','Adams','olivia@example.com','555-765-4321');

INSERT INTO Lease VALUES
(1,1,1,'2023-01-01','2023-01-05','Daily'),
(2,2,2,'2023-02-15','2023-02-28','Monthly'),
(3,3,3,'2023-03-10','2023-03-15','Daily'),
(4,4,4,'2023-04-20','2023-04-30','Monthly'),
(5,5,5,'2023-05-05','2023-05-10','Daily'),
(6,4,3,'2023-06-15','2023-06-30','Monthly'),
(7,7,7,'2023-07-01','2023-07-10','Daily'),
(8,8,8,'2023-08-12','2023-08-15','Monthly'),
(9,3,3,'2023-09-07','2023-09-10','Daily'),
(10,10,10,'2023-10-10','2023-10-31','Monthly');

INSERT INTO Payment VALUES
(1,1,'2023-01-03',200),  (2,2,'2023-02-20',1000),
(3,3,'2023-03-12',75),   (4,4,'2023-04-25',900),
(5,5,'2023-05-07',60),   (6,6,'2023-06-18',1200),
(7,7,'2023-07-03',40),   (8,8,'2023-08-14',1100),
(9,9,'2023-09-09',80),   (10,10,'2023-10-25',1500);

COMMIT;
GO