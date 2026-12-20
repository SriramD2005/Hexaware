IF DB_ID('BankLoanPortfolioDB') IS NULL
    CREATE DATABASE BankLoanPortfolioDB;
GO

USE BankLoanPortfolioDB;
GO

CREATE TABLE Branch (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(80) NOT NULL
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Loan (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_amount DECIMAL(12, 2) NOT NULL,
    installments_overdue INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Loan_Customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT FK_Loan_Branch FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);

CREATE TABLE Repayment (
    repayment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    paid_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Repayment_Loan FOREIGN KEY (loan_id) REFERENCES Loan(loan_id)
);

CREATE TABLE LoanGuarantor (
    loan_id INT NOT NULL,
    guarantor_customer_id INT NOT NULL,
    CONSTRAINT PK_LoanGuarantor PRIMARY KEY (loan_id, guarantor_customer_id),
    CONSTRAINT FK_LoanGuarantor_Loan FOREIGN KEY (loan_id) REFERENCES Loan(loan_id),
    CONSTRAINT FK_LoanGuarantor_Customer
        FOREIGN KEY (guarantor_customer_id) REFERENCES Customer(customer_id)
);
GO
