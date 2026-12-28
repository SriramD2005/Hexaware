GO
BEGIN TRANSACTION
GO
SELECT DB_NAME() as db;
DROP TABLE IF EXISTS Employee;
GO
CREATE TABLE Employee ( EmpID INT PRIMARY KEY, EmpName VARCHAR(50), Department VARCHAR(50), Salary DECIMAL(10,2));

-- =============================================
-- 1. INSERT EMPLOYEE RECORDS
-- =============================================

INSERT INTO Employee
VALUES
    (101, 'Rahul', 'IT', 50000),
    (102, 'Priya', 'HR', 40000),
    (103, 'Kumar', 'IT', 60000),
    (104, 'Sneha', 'Finance', 45000),
    (105, 'Ramesh', 'HR', 55000);


-- =============================================
-- 2. STORED PROCEDURES
-- =============================================

-- 2.1 Get All Employees
GO
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT * FROM Employee;
END;
GO


-- 2.2 Get Employee By ID

CREATE PROCEDURE GetEmployeeById
    @EmpID INT
AS
BEGIN
    SELECT *
    FROM Employee
    WHERE EmpID = @EmpID;
END;
GO


-- 2.3 Delete Employee By ID

CREATE PROCEDURE DeleteEmployee
    @EmpID INT
AS
BEGIN
    DELETE FROM Employee
    WHERE EmpID = @EmpID;
END;
GO


-- =============================================
-- 3. EXECUTE STORED PROCEDURES
-- =============================================

EXEC DeleteEmployee 101;

EXEC GetAllEmployees;

EXEC GetEmployeeById 101;


-- =============================================
-- 4. USER-DEFINED SCALAR FUNCTIONS
-- =============================================

-- 4.1 Add Two Numbers
GO
CREATE FUNCTION dbo.AddNumbers
(
    @Num1 INT,
    @Num2 INT
)
RETURNS INT
AS
BEGIN
    RETURN @Num1 + @Num2;
END;
GO

SELECT dbo.AddNumbers(10, 20) AS Result;


-- 4.2 Calculate Annual Salary
GO
CREATE FUNCTION dbo.GetAnnualSalary
(
    @Salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Salary * 12;
END;
GO

SELECT dbo.GetAnnualSalary(50000);


-- 4.3 Calculate Bonus
GO
CREATE FUNCTION dbo.CalculateBonus
(
    @Salary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Salary * 0.10;
END;
GO


-- 4.4 Determine Salary Band

CREATE OR ALTER FUNCTION dbo.fn_salary_band
(
    @Salary DECIMAL(10,2)
)
RETURNS VARCHAR(10)
AS
BEGIN
    RETURN
        CASE
            WHEN @Salary >= 80000 THEN 'High'
            WHEN @Salary >= 60000 THEN 'Mid'
            ELSE 'Entry'
        END;
END;
GO


-- =============================================
-- 5. USING FUNCTIONS IN SELECT STATEMENTS
-- =============================================

-- 5.1 Calculate Annual Salary

SELECT
    EmpID,
    EmpName,
    Salary,
    dbo.GetAnnualSalary(Salary) AS AnnualSalary
FROM Employee;


-- 5.2 Calculate Annual Salary and Bonus Without Functions

SELECT
    EmpID,
    EmpName,
    Salary,
    Salary * 12 AS AnnualSalary,
    Salary * 0.10 AS Bonus
FROM Employee;


-- 5.3 Use Multiple Functions Together

SELECT
    UPPER(EmpName) AS EmpName,
    Salary,
    dbo.CalculateBonus(Salary) AS Bonus,
    dbo.GetAnnualSalary(Salary) AS AnnualSalary,
    dbo.fn_salary_band(Salary) AS BAND
FROM Employee;
GO
-- =============================================
-- 1. EMPLOYEE TABLE
-- =============================================
drop TABLE  if EXISTS Employee;
CREATE TABLE Employee
(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(1, 'Sita', 10, 65000),
(2, 'Vikram', 10, 50000),
(3, 'Rahul', 20, 85000),
(4, 'Priya', 20, 75000),
(5, 'Kumar', 30, 40000);

-- =============================================
-- 2. COURSE AND LESSON TABLES
-- =============================================

CREATE TABLE Cours
(
    CourseID INT PRIMARY KEY,
    Title VARCHAR(100)
);

CREATE TABLE Lesson
(
    LessonID INT PRIMARY KEY,
    CourseID INT,
    DurationMinutes INT,
    FOREIGN KEY (CourseID) REFERENCES Cours(CourseID)
);

INSERT INTO Cours VALUES
(1, 'SQL Server'),
(2, 'Java Programming'),
(3, 'Python');

INSERT INTO Lesson VALUES
(101, 1, 30),
(102, 1, 45),
(103, 1, 60),
(104, 2, 40),
(105, 2, 50),
(106, 2, 30),
(107, 3, 60),
(108, 3, 90);

-- =============================================
-- 3. STUDENT, ENROLLMENT AND QUIZRESULT TABLES
-- =============================================
DROP TABLE if EXISTS Student;
CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50)
);

CREATE TABLE Enrollment
(
    StudentID INT,
    CourseID INT,
    ProgressPercent INT,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Cours(CourseID)
);

CREATE TABLE QuizResult
(
    StudentID INT,
    CourseID INT,
    Score DECIMAL(5,2),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID, CourseID)
        REFERENCES Enrollment(StudentID, CourseID)
);

INSERT INTO Student VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Chitra'),
(4, 'Deepa'),
(5, 'Karthik');

INSERT INTO Enrollment VALUES
(1, 2, 90),
(2, 2, 75),
(3, 2, 60),
(4, 2, 85),
(5, 1, 95),
(1, 1, 80);

INSERT INTO QuizResult VALUES
(1, 2, 95),
(2, 2, 80),
(3, 2, 65),
(5, 1, 90);


-- =============================================
-- 4. SCALAR FUNCTION: SALARY BAND
-- =============================================
GO
CREATE OR ALTER FUNCTION dbo.fn_salary_band
(
    @Salary DECIMAL(10,2)
)
RETURNS VARCHAR(10)
AS
BEGIN
    RETURN CASE
        WHEN @Salary >= 80000 THEN 'High'
        WHEN @Salary >= 60000 THEN 'Mid'
        ELSE 'Entry'
    END;
END;
GO

SELECT
    EmpName,
    dbo.fn_salary_band(Salary) AS Band
FROM Employee
WHERE DeptID = 10;
GO


-- =============================================
-- 5. SCALAR FUNCTION: COURSE DURATION
-- =============================================

CREATE OR ALTER FUNCTION dbo.fn_course_duration
(
    @CourseID INT
)
RETURNS INT
AS
BEGIN
    RETURN
    (
        SELECT COALESCE(SUM(DurationMinutes), 0)
        FROM Lesson
        WHERE CourseID = @CourseID
    );
END;
GO

SELECT
    Title,
    dbo.fn_course_duration(CourseID) AS Minutes
FROM Cours
ORDER BY CourseID;
GO


-- =============================================
-- 6. INLINE TABLE-VALUED FUNCTION: DEPARTMENT STAFF
-- =============================================

CREATE OR ALTER FUNCTION dbo.fn_dept_staff
(
    @DeptID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT EmpName, Salary
    FROM Employee
    WHERE DeptID = @DeptID
);
GO

SELECT *
FROM dbo.fn_dept_staff(10);
GO


-- =============================================
-- 7. INLINE TABLE-VALUED FUNCTION: COURSE ROSTER
-- =============================================

CREATE OR ALTER FUNCTION dbo.fn_course_roster
(
    @CourseID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        s.FirstName,
        en.ProgressPercent,
        q.Score
    FROM Enrollment en
    JOIN Student s
        ON s.StudentID = en.StudentID
    LEFT JOIN QuizResult q
        ON q.StudentID = en.StudentID
        AND q.CourseID = en.CourseID
    WHERE en.CourseID = @CourseID
);
GO

SELECT *
FROM dbo.fn_course_roster(2)
ORDER BY ProgressPercent DESC;
GO
SELECT @@TRANCOUNT AS ActiveTransactions;
ROLLBACK;
SELECT @@TRANCOUNT AS ActiveTransactions;