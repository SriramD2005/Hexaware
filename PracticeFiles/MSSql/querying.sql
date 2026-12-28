Puse EmployeeDB;
select * from Employee;
GO
CREATE OR ALTER PROCEDURE selectByName 
@name VARCHAR(50),
@age int = 20
AS BEGIN
SET NOCOUNT ON;
SELECT * from employee as e 
WHERE e.age > @age and e.EmpName = @name;
END;
GO
EXECUTE selectByName "Priya";
GO
CREATE OR ALTER PROCEDURE selectByAgeAndDept
(
    @age int,
    @dept VARCHAR(50)
)
AS BEGIN
SELECT * from Employee 
where Age > @age AND Department = @dept;
END;
GO
EXEC selectByAgeAndDept @age = 20, @dept = "HR";
GO

CREATE OR ALTER PROCEDURE getCount
@count INT OUTPUT
AS BEGIN
SELECT @count = COUNT(*) FROM Employee;
END;
GO
DECLARE @count INT;
EXEC getCount @count output;
select @count as 'the count';
GO
