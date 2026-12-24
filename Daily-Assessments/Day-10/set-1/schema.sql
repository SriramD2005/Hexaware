IF DB_ID('RetailPriceAuditDB') IS NULL
    CREATE DATABASE RetailPriceAuditDB;
GO

USE RetailPriceAuditDB;
GO

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    cost_price DECIMAL(10, 2) NOT NULL,
    product_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE PriceAudit (
    audit_id INT IDENTITY(1, 1) PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10, 2) NOT NULL,
    new_price DECIMAL(10, 2) NOT NULL,
    changed_by SYSNAME NOT NULL,
    changed_at DATETIME2 NOT NULL
);

CREATE TABLE RejectedPriceAttempt (
    attempt_id INT IDENTITY(1, 1) PRIMARY KEY,
    product_id INT NOT NULL,
    attempted_price DECIMAL(10, 2) NOT NULL,
    attempted_by SYSNAME NOT NULL,
    attempted_at DATETIME2 NOT NULL
);
GO
