-- Car Rental: queries 1 to 18
USE CarRental;
GO

-- 1. Set the Mercedes daily rate to 68
UPDATE Vehicle SET dailyRate = 68 WHERE make = 'Mercedes';
GO

-- 2. Delete a customer with their leases and payments
SET XACT_ABORT ON;
DECLARE @DeleteID INT = 9;
BEGIN TRANSACTION;
DELETE p FROM Payment p
JOIN Lease l ON l.leaseID = p.leaseID
WHERE l.customerID = @DeleteID;
DELETE FROM Lease WHERE customerID = @DeleteID;
DELETE FROM Customer WHERE customerID = @DeleteID;
COMMIT;
GO

-- 3. Rename paymentDate to transactionDate
IF COL_LENGTH('Payment', 'paymentDate') IS NOT NULL
    EXEC sp_rename 'Payment.paymentDate', 'transactionDate', 'COLUMN';
GO

-- 4. Find a customer by email
SELECT * FROM Customer WHERE email = 'robert@example.com';

-- 5. Active leases for a customer
-- The data is from 2023, so a date is set here. Use GETDATE() for today.
DECLARE @CustomerID INT = 3, @AsOf DATE = '2023-06-20';
SELECT * FROM Lease
WHERE customerID = @CustomerID AND @AsOf BETWEEN startDate AND endDate;

-- 6. Payments by a customer with a phone number
SELECT p.*
FROM Payment p
JOIN Lease l ON l.leaseID = p.leaseID
JOIN Customer c ON c.customerID = l.customerID
WHERE c.phoneNumber = '555-789-1234';

-- 7. Average daily rate of available cars
SELECT AVG(dailyRate) AS averageRate FROM Vehicle WHERE status = 'available';

-- 8. Car with the highest daily rate
SELECT TOP 1 WITH TIES * FROM Vehicle ORDER BY dailyRate DESC;

-- 9. Cars leased by a customer
SELECT DISTINCT v.*
FROM Vehicle v
JOIN Lease l ON l.vehicleID = v.vehicleID
WHERE l.customerID = 3;

-- 10. Most recent lease
SELECT TOP 1 * FROM Lease ORDER BY startDate DESC;

-- 11. Payments made in 2023
SELECT * FROM Payment
WHERE transactionDate >= '2023-01-01' AND transactionDate < '2024-01-01';

-- 12. Customers with no payments
SELECT c.*
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1 FROM Lease l
    JOIN Payment p ON p.leaseID = l.leaseID
    WHERE l.customerID = c.customerID
);

-- 13. Car details with total payments
SELECT v.vehicleID, v.make, v.model, COALESCE(SUM(p.amount), 0) AS totalPayments
FROM Vehicle v
LEFT JOIN Lease l ON l.vehicleID = v.vehicleID
LEFT JOIN Payment p ON p.leaseID = l.leaseID
GROUP BY v.vehicleID, v.make, v.model;

-- 14. Total payments for each customer
SELECT c.customerID, c.firstName, c.lastName, COALESCE(SUM(p.amount), 0) AS totalPaid
FROM Customer c
LEFT JOIN Lease l ON l.customerID = c.customerID
LEFT JOIN Payment p ON p.leaseID = l.leaseID
GROUP BY c.customerID, c.firstName, c.lastName;

-- 15. Car details for each lease
SELECT l.leaseID, l.startDate, l.endDate, v.make, v.model, v.[year]
FROM Lease l
JOIN Vehicle v ON v.vehicleID = l.vehicleID;

-- 16. Active leases with customer and car
DECLARE @Today DATE = '2023-06-20';
SELECT l.leaseID, c.firstName, c.lastName, v.make, v.model, l.startDate, l.endDate
FROM Lease l
JOIN Customer c ON c.customerID = l.customerID
JOIN Vehicle v ON v.vehicleID = l.vehicleID
WHERE @Today BETWEEN l.startDate AND l.endDate;

-- 17. Customer who has spent the most
SELECT TOP 1 WITH TIES c.firstName, c.lastName, SUM(p.amount) AS totalSpent
FROM Customer c
JOIN Lease l ON l.customerID = c.customerID
JOIN Payment p ON p.leaseID = l.leaseID
GROUP BY c.customerID, c.firstName, c.lastName
ORDER BY SUM(p.amount) DESC;

-- 18. All cars with current lease information
DECLARE @OnDate DATE = '2023-06-20';
SELECT v.vehicleID, v.make, v.model, l.leaseID, l.customerID, l.startDate, l.endDate
FROM Vehicle v
LEFT JOIN Lease l ON l.vehicleID = v.vehicleID
                 AND @OnDate BETWEEN l.startDate AND l.endDate;