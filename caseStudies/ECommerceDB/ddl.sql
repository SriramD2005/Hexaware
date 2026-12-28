-- E-commerce: database and tables
IF DB_ID('EcommerceDB') IS NULL
    CREATE DATABASE EcommerceDB;
GO
USE EcommerceDB;
GO

IF OBJECT_ID('customers', 'U') IS NULL
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    firstName   VARCHAR(50) NOT NULL,
    lastName    VARCHAR(50),
    email       VARCHAR(100) NOT NULL UNIQUE,
    [password]  VARCHAR(100),
    [address]   VARCHAR(200)
);

IF OBJECT_ID('products', 'U') IS NULL
CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    description   VARCHAR(200),
    price         DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stockQuantity INT NOT NULL CHECK (stockQuantity >= 0),
    category      VARCHAR(30)
);

IF OBJECT_ID('cart', 'U') IS NULL
CREATE TABLE cart (
    cart_id     INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    product_id  INT NOT NULL REFERENCES products(product_id),
    quantity    INT NOT NULL CHECK (quantity > 0)
);

IF OBJECT_ID('orders', 'U') IS NULL
CREATE TABLE orders (
    order_id         INT PRIMARY KEY,
    customer_id      INT NOT NULL REFERENCES customers(customer_id),
    order_date       DATE NOT NULL,
    total_price      DECIMAL(10,2) NOT NULL,
    shipping_address VARCHAR(200)
);

IF OBJECT_ID('order_items', 'U') IS NULL
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id      INT NOT NULL REFERENCES orders(order_id),
    product_id    INT NOT NULL REFERENCES products(product_id),
    quantity      INT NOT NULL CHECK (quantity > 0),
    itemAmount    DECIMAL(10,2)
);
GO