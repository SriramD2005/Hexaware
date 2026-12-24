CREATE TABLE DefaultLab (
 eid INT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 designation VARCHAR(30) NOT NULL DEFAULT 'Trainee',
 salary DECIMAL(10,2) NOT NULL DEFAULT 25000.00,
 city VARCHAR(50) DEFAULT 'Bengaluru'
) ENGINE=InnoDB;

INSERT INTO DefaultLab(eid,name) VALUES (1,'Rahul');
INSERT INTO DefaultLab(eid,name,designation,salary,city)
VALUES (2,'Priya',DEFAULT,45000,NULL);
SELECT * FROM DefaultLab ORDER BY eid;

