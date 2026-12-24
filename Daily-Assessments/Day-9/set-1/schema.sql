IF DB_ID('RetailFulfilmentDB') IS NULL
    CREATE DATABASE RetailFulfilmentDB;
GO

USE RetailFulfilmentDB;
GO

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    cost_price DECIMAL(10, 2) NOT NULL,
    selling_price DECIMAL(10, 2) NOT NULL,
    supplier_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    reorder_level INT NOT NULL
);

CREATE TABLE [Order] (
    order_id INT IDENTITY(1, 1) PRIMARY KEY,
    order_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    order_date DATETIME2 NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Order_Customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE OrderLine (
    order_line_id INT IDENTITY(1, 1) PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    line_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_OrderLine_Order FOREIGN KEY (order_id) REFERENCES [Order](order_id),
    CONSTRAINT FK_OrderLine_Product FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE FollowUp (
    follow_up_id INT IDENTITY(1, 1) PRIMARY KEY,
    order_id INT NOT NULL,
    follow_up_date DATETIME2 NOT NULL,
    follow_up_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_FollowUp_Order FOREIGN KEY (order_id) REFERENCES [Order](order_id)
);
GO
