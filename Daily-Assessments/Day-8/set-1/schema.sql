IF DB_ID('BankFundsDB') IS NULL
    CREATE DATABASE BankFundsDB;
GO

USE BankFundsDB;
GO

CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL CHECK (balance >= 0),
    account_status VARCHAR(20) NOT NULL
);

CREATE TABLE AccountTransaction (
    transaction_id INT IDENTITY(1, 1) PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_date DATETIME2 NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    balance_after DECIMAL(12, 2) NOT NULL,
    transfer_id UNIQUEIDENTIFIER NULL,
    CONSTRAINT FK_AccountTransaction_Account
        FOREIGN KEY (account_id) REFERENCES Account(account_id)
);
GO
