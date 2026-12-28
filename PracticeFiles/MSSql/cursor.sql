
-- =============================================
-- CURSOR IN SQL SERVER
-- =============================================

-- 1. DROP AND CREATE EMPLOYEE TABLE

DROP TABLE IF EXISTS Employee;
GO

CREATE TABLE Employee
(
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
GO


-- 2. INSERT EMPLOYEE RECORDS

INSERT INTO Employee
VALUES
(101, 'Rahul', 'IT', 35000),
(102, 'Priya', 'HR', 40000),
(103, 'Arjun', 'IT', 50000),
(104, 'Sneha', 'Finance', 45000),
(105, 'Kiran', 'HR', 30000);

SELECT * FROM Employee;
GO


-- =============================================
-- EXAMPLE 1: DISPLAY EMPLOYEE NAMES USING CURSOR
-- =============================================

DECLARE @Name VARCHAR(50);

-- Declare Cursor
DECLARE emp_cursor CURSOR FOR
SELECT EmpName
FROM Employee;

-- Open Cursor
OPEN emp_cursor;

-- Fetch First Record
FETCH NEXT FROM emp_cursor INTO @Name;

-- Iterate Through Records
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @Name;

    FETCH NEXT FROM emp_cursor INTO @Name;
END;

-- Close Cursor
CLOSE emp_cursor;

-- Deallocate Cursor
DEALLOCATE emp_cursor;
GO
-- Example 3: Increase Every Employee's Salary by 10%
DECLARE ec CURSOR LOCAL FAST_FORWARD
FOR SELECT empid from employee;
DECLARE @id INT;
OPEN ec;
FETCH NEXT FROM ec INTO @id;
SELECT * from Employee;
WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE Employee set Salary = Salary + (1/10.0 * Salary) where EmpId = @id;
        FETCH NEXT FROM ec INTO @id;
    END;
CLOSE ec;
DEALLOCATE ec;
SELECT * from Employee;
