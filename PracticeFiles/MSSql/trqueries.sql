use EmployeeDB;
USE EmployeeDB;
GO
CREATE TABLE employee1 (
    EmpID INT PRIMARY KEY IDENTITY(1,1),
    EmpName VARCHAR(50) NOT NULL,
    Designation VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);
INSERT INTO employee1 (EmpName, Designation, Salary)
VALUES
('Ram', 'Developer', 45000),
('Priya', 'Developer', 55000),
('Arun', 'Developer', 60000),
('Kumar', 'Tester', 35000),
('Divya', 'Tester', 40000),
('Rahul', 'Manager', 75000);
GO
CREATE or ALTER PROCEDURE countByDesignation

(

    @designation VARCHAR(50),

    @total INT OUTPUT

)

AS

BEGIN

    SELECT @total = COUNT(*)

    FROM employee1

    WHERE designation = @designation;

END;

GO
 
DECLARE @result INT;
 
EXEC countByDesignation 'Developer', @result OUTPUT;
 
SELECT @result AS TotalEmployees;

GO
CREATE OR ALTER PROCEDURE getTotalSalary

(

    @designation VARCHAR(50),

    @total DECIMAL(10,2) OUTPUT

)

AS

BEGIN

    SELECT @total = SUM(salary)

    FROM employee1

    WHERE designation = @designation;

END;

GO
 
DECLARE @result DECIMAL(10,2);
 
EXEC getTotalSalary 'Developer', @result OUTPUT;
 
SELECT @result AS TotalSalary;

PRINT ('HIGH HELLO %d', 6)
RAISERROR('LAST ERROR last error %d', 10, 10, @@ERROR);