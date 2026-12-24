IF DB_ID('InsurancePremiumDB') IS NULL
    CREATE DATABASE InsurancePremiumDB;
GO

USE InsurancePremiumDB;
GO

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL
);

CREATE TABLE Agent (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL
);

CREATE TABLE Policy (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    agent_id INT NOT NULL,
    policy_status VARCHAR(20) NOT NULL,
    renewal_date DATE NOT NULL,
    base_premium DECIMAL(12, 2) NOT NULL,
    premium_amount DECIMAL(12, 2) NOT NULL,
    CONSTRAINT FK_Policy_Customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT FK_Policy_Agent FOREIGN KEY (agent_id) REFERENCES Agent(agent_id)
);

CREATE TABLE Claim (
    claim_id INT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Claim_Policy FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
);

CREATE TABLE PolicyAudit (
    audit_id INT IDENTITY(1, 1) PRIMARY KEY,
    policy_id INT NOT NULL,
    old_premium DECIMAL(12, 2) NOT NULL,
    new_premium DECIMAL(12, 2) NOT NULL,
    audit_date DATETIME2 NOT NULL,
    CONSTRAINT FK_PolicyAudit_Policy FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
);
GO
