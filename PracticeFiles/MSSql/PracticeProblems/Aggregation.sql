use EmployeeDB;
--EXEC sp_help 'Employee';
SELECT STRING_AGG(studentName, ', ') FROM Student;

select Department, STRING_AGG(empname, ', ')
WITHIN GROUP(ORDER BY empname) as Names
FROM Employee
GROUP BY Department;