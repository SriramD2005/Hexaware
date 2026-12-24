create DATABASE if not EXISTS sql_training;
USE sql_training;
SELECT DATABASE();
SHOW DATABASES;

CREATE TABLE departments (
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE employees (
 emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50) NOT NULL,
 dept_id INT,
 salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
 city VARCHAR(40),
 FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
) ENGINE=InnoDB;

INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales');
INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city) VALUES
(101, 'Asha', 1, 60000, 'Bangalore'),
(102, 'Ravi', 2, 45000, 'Mysore'),
(103, 'Neha', 1, 75000, 'Bangalore'),
(104, 'Kiran', 3, 50000, 'Pune'),
(105, 'Meera', 2, 55000, 'Bangalore'),
(106, 'Arjun', NULL, 40000, NULL);
SELECT * FROM employees ORDER BY emp_id;

CREATE TABLE emp_schema (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE,
 age INT CHECK (age >= 18),
 salary DECIMAL(10,2) DEFAULT 30000.00,
 city VARCHAR(40) DEFAULT 'Bangalore'
) ENGINE=InnoDB;
SHOW TABLES;
DESCRIBE emp_schema;
SHOW CREATE TABLE emp_schema;

ALTER TABLE emp_schema ADD phone VARCHAR(15);
ALTER TABLE emp_schema MODIFY phone VARCHAR(20);
ALTER TABLE emp_schema RENAME COLUMN phone TO mobile;
DESCRIBE emp_schema;

