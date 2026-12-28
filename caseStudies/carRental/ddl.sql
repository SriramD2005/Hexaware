-- Car Rental: database and tables
IF DB_ID('CarRental') IS NULL
    CREATE DATABASE CarRental;
GO
USE CarRental;
GO

IF OBJECT_ID('Vehicle', 'U') IS NULL
CREATE TABLE Vehicle (
    vehicleID         INT PRIMARY KEY,
    make              VARCHAR(50) NOT NULL,
    model             VARCHAR(50) NOT NULL,
    [year]            INT,
    dailyRate         DECIMAL(10,2) CHECK (dailyRate > 0),
    status            VARCHAR(15) CHECK (status IN ('available', 'notAvailable')),
    passengerCapacity INT,
    engineCapacity    INT
);

IF OBJECT_ID('Customer', 'U') IS NULL
CREATE TABLE Customer (
    customerID  INT PRIMARY KEY,
    firstName   VARCHAR(50),
    lastName    VARCHAR(50),
    email       VARCHAR(100) UNIQUE,
    phoneNumber VARCHAR(20)
);

IF OBJECT_ID('Lease', 'U') IS NULL
CREATE TABLE Lease (
    leaseID    INT PRIMARY KEY,
    vehicleID  INT NOT NULL REFERENCES Vehicle(vehicleID),
    customerID INT NOT NULL REFERENCES Customer(customerID),
    startDate  DATE,
    endDate    DATE,
    leaseType  VARCHAR(10) CHECK (leaseType IN ('Daily', 'Monthly'))
);

IF OBJECT_ID('Payment', 'U') IS NULL
CREATE TABLE Payment (
    paymentID   INT PRIMARY KEY,
    leaseID     INT NOT NULL REFERENCES Lease(leaseID),
    paymentDate DATE,
    amount      DECIMAL(10,2) CHECK (amount > 0)
);
GO