IF DB_ID('RetailReturnsDB') IS NULL
    CREATE DATABASE RetailReturnsDB;
GO

USE RetailReturnsDB;
GO

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
);

CREATE TABLE ProductSales (
    product_id INT PRIMARY KEY,
    units_sold INT NOT NULL,
    CONSTRAINT FK_ProductSales_Product
        FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(80) NOT NULL,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    store_id INT NOT NULL,
    manager_id INT NULL,
    CONSTRAINT FK_ReturnEmployee_Store FOREIGN KEY (store_id) REFERENCES Store(store_id),
    CONSTRAINT FK_ReturnEmployee_Manager
        FOREIGN KEY (manager_id) REFERENCES Employee(employee_id)
);

CREATE TABLE ReturnHeader (
    return_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    employee_id INT NOT NULL,
    return_date DATE NOT NULL,
    CONSTRAINT FK_Return_Customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT FK_Return_Store FOREIGN KEY (store_id) REFERENCES Store(store_id),
    CONSTRAINT FK_Return_Employee FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE ReturnItem (
    return_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT PK_ReturnItem PRIMARY KEY (return_id, product_id),
    CONSTRAINT FK_ReturnItem_Return
        FOREIGN KEY (return_id) REFERENCES ReturnHeader(return_id),
    CONSTRAINT FK_ReturnItem_Product
        FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Refund (
    refund_id INT PRIMARY KEY,
    return_id INT NULL,
    refund_amount DECIMAL(10, 2) NOT NULL,
    refund_date DATE NOT NULL,
    CONSTRAINT FK_Refund_Return
        FOREIGN KEY (return_id) REFERENCES ReturnHeader(return_id)
);
GO
