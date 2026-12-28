use EmployeeDB;
GO
BEGIN transaction
DECLARE @age INT = 20, @name VARCHAR(50), @count INT;
select @count = count(*) from employee;
if @count > 3 
    print concat('no of employees: ', @count);
else 
    print 'the cound is very low'

select age,
    case when age < 30 then 'young'
         when age > 35 then 'old'
         else 'mid age'
         END
    AS 'category'
FROM employee;
ROLLBACK;

GO
CREATE OR ALTER PROCEDURE divideNums(
    @a int, @b int,
    @res int OUTPUT
)
AS BEGIN
    BEGIN TRY
        select @res = @a/@b;
    END TRY
    BEGIN CATCH
        PRINT CONCAT('error is: ', ERROR_MESSAGE());
    END CATCH
END;
GO
DECLARE @res int;
EXEC divideNums 2, 0, @res output
SELECT @res as 'division res'
GO

CREATE OR ALTER PROCEDURE validateSalary
@salary INT
as BEGIN
    IF @salary <= 0 
        BEGIN
        THROW 50001, 'salary is not valid',1;
        END
    ELSE 
        BEGIN
            SELECT 'valid salary' as sal_stat;
        END
END
GO
EXECUTE validateSalary -100

go
select CAST(22.0/7 AS decimal(3, 2)) as 'the pi';
GO
