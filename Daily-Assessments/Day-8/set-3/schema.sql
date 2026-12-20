IF DB_ID('RetailReservationDB') IS NULL
    CREATE DATABASE RetailReservationDB;
GO

USE RetailReservationDB;
GO

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Orders (
    order_id INT IDENTITY(1, 1) PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_ReservationOrder_Customer
        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE OrderLine (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT PK_ReservationOrderLine PRIMARY KEY (order_id, product_id),
    CONSTRAINT FK_ReservationOrderLine_Order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CONSTRAINT FK_ReservationOrderLine_Product
        FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
GO

CREATE TYPE dbo.OrderLineInput AS TABLE (
    product_id INT NOT NULL PRIMARY KEY,
    quantity INT NOT NULL
);
GO
