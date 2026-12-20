INSERT INTO Category VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Footwear'),
(4, 'Furniture'),
(5, 'Groceries'),
(6, 'Books'),
(7, 'Toys'),
(8, 'Sports'),
(9, 'Beauty'),
(10, 'Stationery');

INSERT INTO Supplier VALUES
(1, 'TechWorld', '9876500001'),
(2, 'FashionHub', '9876500002'),
(3, 'ShoeMart', '9876500003'),
(4, 'HomeStyle', '9876500004'),
(5, 'FreshSupply', '9876500005'),
(6, 'BookHouse', '9876500006'),
(7, 'ToyLand', '9876500007'),
(8, 'SportZone', '9876500008'),
(9, 'GlowCare', '9876500009'),
(10, 'PaperPoint', '9876500010');

INSERT INTO Warehouse VALUES
(1, 'Chennai Central'),
(2, 'Bangalore North'),
(3, 'Mumbai West'),
(4, 'Delhi Central'),
(5, 'Hyderabad East'),
(6, 'Kochi South'),
(7, 'Pune Central'),
(8, 'Coimbatore North'),
(9, 'Kolkata East'),
(10, 'Jaipur Central');

INSERT INTO Product VALUES
('SKU001', 'Laptop', 1, 1),
('SKU002', 'T-Shirt', 2, 2),
('SKU003', 'Running Shoes', 3, 3),
('SKU004', 'Office Chair', 4, 4),
('SKU005', 'Rice Bag', 5, 5),
('SKU006', 'Java Programming', 6, 6),
('SKU007', 'Remote Car', 7, 7),
('SKU008', 'Cricket Bat', 8, 8),
('SKU009', 'Face Cream', 9, 9),
('SKU010', 'Notebook', 10, 10);

INSERT INTO Inventory
    (sku, warehouse_id, quantity, reorder_level)
VALUES
('SKU001', 1, 50, 10),
('SKU002', 2, 100, 20),
('SKU003', 3, 75, 15),
('SKU004', 4, 30, 5),
('SKU005', 5, 200, 40),
('SKU006', 6, 60, 10),
('SKU007', 7, 45, 10),
('SKU008', 8, 25, 5),
('SKU009', 9, 80, 15),
('SKU010', 10, 150, 30);

-- 1. Duplicate primary key
INSERT INTO Product
VALUES ('SKU001', 'Another Laptop', 1, 1);

-- 2. Missing parent category
INSERT INTO Product
VALUES ('SKU011', 'New Product', 99, 1);

-- 3. Negative quantity
INSERT INTO Inventory
VALUES ('SKU001', 2, -10, 5);

-- 4. NULL in mandatory column
INSERT INTO Product
VALUES ('SKU011', NULL, 1, 1);

SELECT supplier_id, supplier_name, supplier_phone
FROM Supplier
WHERE supplier_id = 1;

UPDATE Supplier
SET supplier_phone = '9123456780'
WHERE supplier_id = 1;

SELECT supplier_id, supplier_name, supplier_phone
FROM Supplier
WHERE supplier_id = 1;

SELECT *
FROM Product
WHERE sku = 'SKU010';

SELECT *
FROM Inventory
WHERE sku = 'SKU010';

DELETE FROM Product
WHERE sku = 'SKU010';

SELECT *
FROM Product
WHERE sku = 'SKU010';

SELECT *
FROM Inventory
WHERE sku = 'SKU010';