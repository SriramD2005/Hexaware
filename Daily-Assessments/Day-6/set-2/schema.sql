IF DB_ID('InsuranceReportingDB') IS NULL
    CREATE DATABASE InsuranceReportingDB;
GO

USE InsuranceReportingDB;
GO

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Agent (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL
);

CREATE TABLE Policy (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    annual_premium DECIMAL(10, 2) NOT NULL,
    policy_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Policy_Customer
        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT FK_Policy_Product
        FOREIGN KEY (product_id) REFERENCES Product(product_id),
    CONSTRAINT FK_Policy_Agent
        FOREIGN KEY (agent_id) REFERENCES Agent(agent_id)
);

CREATE TABLE PremiumPayment (
    payment_id INT PRIMARY KEY,
    policy_id INT NOT NULL,
    paid_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_PremiumPayment_Policy
        FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
);

CREATE TABLE Claim (
    claim_id INT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_date DATE NOT NULL,
    settlement_amount DECIMAL(10, 2) NULL,
    claim_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Claim_Policy
        FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
);
GO
