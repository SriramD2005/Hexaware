IF DB_ID('TelecomBalanceDB') IS NULL
    CREATE DATABASE TelecomBalanceDB;
GO

USE TelecomBalanceDB;
GO

CREATE TABLE Subscriber (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    subscriber_type VARCHAR(20) NOT NULL,
    balance DECIMAL(10, 2) NOT NULL CHECK (balance >= 0),
    validity_date DATE NOT NULL
);

CREATE TABLE RechargePlan (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    validity_days INT NOT NULL CHECK (validity_days > 0)
);

CREATE TABLE RechargeHistory (
    recharge_id INT IDENTITY(1, 1) PRIMARY KEY,
    subscriber_id INT NOT NULL,
    plan_id INT NOT NULL,
    recharge_date DATETIME2 NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_RechargeHistory_Subscriber
        FOREIGN KEY (subscriber_id) REFERENCES Subscriber(subscriber_id),
    CONSTRAINT FK_RechargeHistory_Plan
        FOREIGN KEY (plan_id) REFERENCES RechargePlan(plan_id)
);

CREATE TABLE Notification (
    notification_id INT IDENTITY(1, 1) PRIMARY KEY,
    subscriber_id INT NOT NULL,
    notification_text VARCHAR(200) NOT NULL,
    notification_date DATETIME2 NOT NULL,
    is_read BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Notification_Subscriber
        FOREIGN KEY (subscriber_id) REFERENCES Subscriber(subscriber_id)
);
GO
