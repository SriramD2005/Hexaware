-- E-commerce: data (run once after 01)
USE EcommerceDB;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO customers (customer_id, firstName, lastName, email, [address]) VALUES
(1,'John','Doe','johndoe@example.com','123 Main St, City'),
(2,'Jane','Smith','janesmith@example.com','456 Elm St, Town'),
(3,'Robert','Johnson','robert@example.com','789 Oak St, Village'),
(4,'Sarah','Brown','sarah@example.com','101 Pine St, Suburb'),
(5,'David','Lee','david@example.com','234 Cedar St, District'),
(6,'Laura','Hall','laura@example.com','567 Birch St, County'),
(7,'Michael','Davis','michael@example.com','890 Maple St, State'),
(8,'Emma','Wilson','emma@example.com','321 Redwood St, Country'),
(9,'William','Taylor','william@example.com','432 Spruce St, Province'),
(10,'Olivia','Adams','olivia@example.com','765 Fir St, Territory');

INSERT INTO products (product_id, name, description, price, stockQuantity, category) VALUES
(1,'Laptop','High-performance laptop',800,10,'Electronics'),
(2,'Smartphone','Latest smartphone',600,15,'Electronics'),
(3,'Tablet','Portable tablet',300,20,'Electronics'),
(4,'Headphones','Noise-canceling',150,30,'Electronics'),
(5,'TV','4K Smart TV',900,5,'Electronics'),
(6,'Coffee Maker','Automatic coffee maker',50,25,'Appliances'),
(7,'Refrigerator','Energy-efficient',700,10,'Appliances'),
(8,'Microwave Oven','Countertop microwave',80,15,'Appliances'),
(9,'Blender','High-speed blender',70,20,'Appliances'),
(10,'Vacuum Cleaner','Bagless vacuum cleaner',120,10,'Appliances');

INSERT INTO orders (order_id, customer_id, order_date, total_price) VALUES
(1,1,'2023-01-05',1200), (2,2,'2023-02-10',900),
(3,3,'2023-03-15',300),  (4,4,'2023-04-20',150),
(5,5,'2023-05-25',1800), (6,6,'2023-06-30',400),
(7,7,'2023-07-05',700),  (8,8,'2023-08-10',160),
(9,9,'2023-09-15',140),  (10,10,'2023-10-20',1400);

UPDATE o SET shipping_address = c.[address]
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, itemAmount) VALUES
(1,1,1,2,1600), (2,1,3,1,300),  (3,2,2,3,1800), (4,3,5,2,1800),
(5,4,4,4,600),  (6,4,6,1,50),   (7,5,1,1,800),  (8,5,2,2,1200),
(9,6,10,2,240), (10,6,9,3,210);

INSERT INTO cart (cart_id, customer_id, product_id, quantity) VALUES
(1,1,1,2), (2,1,3,1), (3,2,2,3), (4,3,4,4), (5,3,5,2),
(6,4,6,1), (7,5,1,1), (8,6,10,2), (9,6,9,3), (10,7,7,2);

COMMIT;
GO