IF DB_ID('RetailInventoryDB') IS NULL
    CREATE DATABASE RetailInventoryDB;
GO

USE RetailInventoryDB;
GO

CREATE TABLE Category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Supplier (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Warehouse (
    warehouse_id INT PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    sku VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,

    CONSTRAINT FK_Product_Category
        FOREIGN KEY (category_id)
        REFERENCES Category(category_id)
        ON DELETE NO ACTION,

    CONSTRAINT FK_Product_Supplier
        FOREIGN KEY (supplier_id)
        REFERENCES Supplier(supplier_id)
        ON DELETE NO ACTION
);

CREATE TABLE Inventory (
    sku VARCHAR(20),
    warehouse_id INT,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,

    CONSTRAINT PK_Inventory
        PRIMARY KEY (sku, warehouse_id),

    CONSTRAINT CHK_Inventory_Quantity
        CHECK (quantity >= 0),

    CONSTRAINT CHK_Inventory_Reorder
        CHECK (reorder_level >= 0),

    CONSTRAINT FK_Inventory_Product
        FOREIGN KEY (sku)
        REFERENCES Product(sku)
        ON DELETE CASCADE,

    CONSTRAINT FK_Inventory_Warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES Warehouse(warehouse_id)
        ON DELETE NO ACTION
);
GO