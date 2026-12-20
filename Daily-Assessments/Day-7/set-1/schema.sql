IF DB_ID('LogisticsShipmentDB') IS NULL
    CREATE DATABASE LogisticsShipmentDB;
GO

USE LogisticsShipmentDB;
GO

CREATE TABLE Hub (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(50) NOT NULL
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Carrier (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    hub_id INT NOT NULL,
    supervisor_id INT NULL,
    CONSTRAINT FK_Employee_Hub FOREIGN KEY (hub_id) REFERENCES Hub(hub_id),
    CONSTRAINT FK_Employee_Supervisor
        FOREIGN KEY (supervisor_id) REFERENCES Employee(employee_id)
);

CREATE TABLE Shipment (
    shipment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    destination_hub_id INT NOT NULL,
    promised_date DATE NOT NULL,
    delivered_at DATE NULL,
    shipping_cost DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Shipment_Customer
        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT FK_Shipment_Carrier
        FOREIGN KEY (carrier_id) REFERENCES Carrier(carrier_id),
    CONSTRAINT FK_Shipment_OriginHub
        FOREIGN KEY (origin_hub_id) REFERENCES Hub(hub_id),
    CONSTRAINT FK_Shipment_DestinationHub
        FOREIGN KEY (destination_hub_id) REFERENCES Hub(hub_id)
);

CREATE TABLE DeliveryEvent (
    event_id INT PRIMARY KEY,
    shipment_id INT NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    event_time DATETIME2 NOT NULL,
    CONSTRAINT FK_DeliveryEvent_Shipment
        FOREIGN KEY (shipment_id) REFERENCES Shipment(shipment_id)
);
GO
