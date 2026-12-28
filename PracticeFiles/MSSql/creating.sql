CREATE DATABASE EmployeeDB;

GO

USE EmployeeDB;
CREATE TABLE Employee (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);
INSERT INTO Employee
VALUES (101, 'Ravi', 25, 35000, 'IT');

INSERT INTO Employee VALUES
(102, 'Priya', 28, 45000, 'HR'),
(103, 'Rajesh', 30, 55000, 'IT'),
(104, 'Sneha', 26, 40000, 'Finance'),
(105, 'Kiran', 35, 65000, 'Manager'),
(106, 'Anjali', 24, 30000, 'IT'),
(107, 'Manoj', 32, 50000, 'Sales'),
(108, 'Divya', 29, 48000, 'HR'),
(109, 'Arun', 31, 52000, 'Finance'),
(110, 'Pooja', 27, 38000, 'Sales');

SELECT * FROM Employee

WHERE EmpId = 101;
 
SELECT * FROM Employee;
 
SELECT * FROM Employee

WHERE Department = 'IT';
 
SELECT * FROM Employee

WHERE Salary > 40000;
 
SELECT EmpName, Salary

FROM Employee;
 
SELECT TOP 5 * FROM Employee

ORDER BY EmpId;
 
UPDATE Employee

SET Salary = 60000,

    Department = 'HR'

WHERE EmpId = 103;
 
UPDATE Employee

SET Salary = 50000

WHERE EmpId = 101;
 
 go
 set implicit_transactions on;
 INSERT INTO Employee VALUES
(151, 'Piyan', 28, 45000, 'HR')
 select SCOPE_IDENTITY() as id;
rollback;
 go