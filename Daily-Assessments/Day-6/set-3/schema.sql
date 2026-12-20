IF DB_ID('TelecomReportingDB') IS NULL
    CREATE DATABASE TelecomReportingDB;
GO

USE TelecomReportingDB;
GO

CREATE TABLE Plan (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    data_limit_mb INT NOT NULL,
    monthly_fee DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Subscriber (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL UNIQUE,
    plan_id INT NOT NULL,
    circle VARCHAR(50) NOT NULL,
    CONSTRAINT FK_Subscriber_Plan
        FOREIGN KEY (plan_id) REFERENCES Plan(plan_id)
);

CREATE TABLE CallRecord (
    call_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    started_at DATETIME2 NOT NULL,
    duration_seconds INT NOT NULL,
    data_mb INT NULL,
    cell_tower VARCHAR(20) NOT NULL,
    CONSTRAINT FK_CallRecord_Subscriber
        FOREIGN KEY (subscriber_id) REFERENCES Subscriber(subscriber_id)
);

CREATE TABLE Invoice (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    billing_month DATE NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    paid_at DATE NULL,
    CONSTRAINT FK_Invoice_Subscriber
        FOREIGN KEY (subscriber_id) REFERENCES Subscriber(subscriber_id)
);
GO
