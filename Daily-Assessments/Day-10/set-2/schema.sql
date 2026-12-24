IF DB_ID('BankBalanceGuardDB') IS NULL
    CREATE DATABASE BankBalanceGuardDB;
GO

USE BankBalanceGuardDB;
GO

CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL
);

CREATE TABLE AccountTransaction (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    CONSTRAINT FK_AccountTransaction_Account
        FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

CREATE TABLE AccountTransactionAudit (
    audit_id INT IDENTITY(1, 1) PRIMARY KEY,
    transaction_id INT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    old_account_id INT NULL,
    new_account_id INT NULL,
    old_amount DECIMAL(12, 2) NULL,
    new_amount DECIMAL(12, 2) NULL,
    old_transaction_type VARCHAR(20) NULL,
    new_transaction_type VARCHAR(20) NULL,
    changed_by SYSNAME NOT NULL,
    changed_at DATETIME2 NOT NULL
);
GO
