USE master;
GO
DROP DATABASE IF EXISTS TriggerPractice;
GO
CREATE DATABASE TriggerPractice;
GO
USE TriggerPractice;
GO

CREATE TABLE dbo.Department (
    DeptID   INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL);

CREATE TABLE dbo.Employee (
    EmpID   INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    DeptID  INT NOT NULL REFERENCES dbo.Department(DeptID),
    Salary  DECIMAL(10,2) NOT NULL);

CREATE TABLE dbo.Cours (
    CourseID    INT PRIMARY KEY,
    Title       VARCHAR(100) NOT NULL,
    IsPublished BIT NOT NULL DEFAULT 1);

CREATE TABLE dbo.Lesson (
    LessonID        INT PRIMARY KEY,
    CourseID        INT NOT NULL REFERENCES dbo.Cours(CourseID),
    Title           VARCHAR(100) NOT NULL,
    SequenceOrder   INT NOT NULL,
    DurationMinutes INT NOT NULL,
    CONSTRAINT UQ_Lesson_Seq UNIQUE (CourseID, SequenceOrder));

CREATE TABLE dbo.Enrollment (
    EnrollmentID    INT IDENTITY(1,1) PRIMARY KEY,
    StudentID       INT NOT NULL,
    CourseID        INT NOT NULL REFERENCES dbo.Cours(CourseID),
    ProgressPercent DECIMAL(5,2) NOT NULL DEFAULT 0);
GO

INSERT INTO dbo.Department (DeptID, DeptName) VALUES
 (10, 'IT'), (20, 'HR'), (30, 'Sales'), (40, 'Research');

INSERT INTO dbo.Employee (EmpID, EmpName, DeptID, Salary) VALUES
 (1, 'Kumar',  20, 45000),
 (2, 'Priya',  20, 70000),
 (3, 'Sita',   10, 65000),
 (4, 'Vikram', 10, 50000),
 (5, 'Meena',  30, 55000),
 (6, 'John',   30, 47000);

INSERT INTO dbo.Cours (CourseID, Title) VALUES
 (1, 'SQL Basics'),
 (2, 'Python Basics'),
 (3, 'MongoDB Essentials'),
 (4, 'Cloud Basics');

INSERT INTO dbo.Lesson (LessonID, CourseID, Title, SequenceOrder, DurationMinutes) VALUES
 (1, 1, 'Select queries', 1, 30),
 (2, 1, 'Joins',          2, 45),
 (3, 2, 'Variables',      1, 30),
 (4, 2, 'Loops',          2, 40),
 (5, 3, 'Documents',      1, 35);

-- EnrollmentIDs 6 and 7 are the course 3 rows used in the audit test
INSERT INTO dbo.Enrollment (StudentID, CourseID, ProgressPercent) VALUES
 (1, 1, 20), (2, 1, 50), (3, 2, 0), (4, 2, 75), (5, 1, 90),
 (1, 3, 60), (2, 3, 10);
GO

-- 1. Basic AFTER INSERT trigger
CREATE OR ALTER TRIGGER dbo.trg_employee_hello
ON dbo.Employee
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    PRINT CONCAT('New employees: ',
                 (SELECT COUNT(*) FROM inserted));
END;
GO
INSERT INTO Employee (EmpID, EmpName, DeptID, Salary) VALUES
 (7, 'Arun', 30, 48000),
 (8, 'Bina', 40, 52000);
GO

-- 2. Trigger on Lesson
CREATE OR ALTER TRIGGER dbo.trg_lesson_added
ON dbo.Lesson
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    PRINT CONCAT('Lessons added: ',
                 (SELECT COUNT(*) FROM inserted));
END;
GO
INSERT INTO Lesson (LessonID, CourseID, Title,
                    SequenceOrder, DurationMinutes) VALUES
 (10, 4, 'Cloud concepts', 1, 30),
 (11, 4, 'Virtual machines', 2, 40);
GO

-- 3. INSTEAD OF DELETE as a guard
CREATE OR ALTER TRIGGER dbo.trg_dept_delete
ON dbo.Department
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM Employee e JOIN deleted d ON d.DeptID = e.DeptID)
        THROW 50040, 'Department still has employees.', 1;
    DELETE dp FROM dbo.Department dp
    JOIN   deleted d ON d.DeptID = dp.DeptID;
END;
GO
DELETE FROM Department WHERE DeptID = 10;  
GO
DELETE FROM Department WHERE DeptID = 40;  
GO

-- 4. Soft delete (archive a course)
CREATE OR ALTER TRIGGER dbo.trg_course_archive
ON dbo.Cours
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c
    SET    c.IsPublished = 0
    FROM   dbo.Cours c
    JOIN   deleted d ON d.CourseID = c.CourseID;
END;
GO
DELETE FROM Cours WHERE CourseID = 3;
SELECT CourseID, Title, IsPublished
FROM   Cours WHERE CourseID = 3;
GO

-- 5. Salary audit trail
CREATE TABLE dbo.SalaryAudit (
    AuditID INT IDENTITY PRIMARY KEY, EmpID INT,
    OldSalary DECIMAL(10,2), NewSalary DECIMAL(10,2),
    ChangedAt DATETIME2 DEFAULT SYSDATETIME(),
    ChangedBy SYSNAME   DEFAULT SUSER_SNAME());
GO
CREATE OR ALTER TRIGGER dbo.trg_salary_audit
ON dbo.Employee AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.SalaryAudit (EmpID, OldSalary, NewSalary)
    SELECT i.EmpID, d.Salary, i.Salary
    FROM   inserted i JOIN deleted d ON d.EmpID = i.EmpID
    WHERE  i.Salary <> d.Salary;
END;
GO
UPDATE Employee SET Salary = Salary * 1.10 WHERE DeptID = 10;
GO

-- 6. Enrollment audit (case study)
CREATE TABLE dbo.EnrollmentAudit (
    AuditID      INT IDENTITY(1,1) PRIMARY KEY,
    EnrollmentID INT, Action VARCHAR(10),
    OldProgress DECIMAL(5,2), NewProgress DECIMAL(5,2),
    ChangedAt DATETIME2 DEFAULT SYSDATETIME(),
    ChangedBy SYSNAME   DEFAULT SUSER_SNAME());
GO
CREATE OR ALTER TRIGGER dbo.trg_enrollment_audit
ON dbo.Enrollment AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.EnrollmentAudit (EnrollmentID, Action, OldProgress, NewProgress)
    SELECT COALESCE(i.EnrollmentID, d.EnrollmentID),
           CASE WHEN i.EnrollmentID IS NOT NULL AND d.EnrollmentID IS NOT NULL
                     THEN 'UPDATE'
                WHEN i.EnrollmentID IS NOT NULL THEN 'INSERT'
                ELSE 'DELETE' END,
           d.ProgressPercent, i.ProgressPercent
    FROM   inserted i
    FULL   JOIN deleted d ON d.EnrollmentID = i.EnrollmentID;
END;
GO

-- 7. Test the audit
UPDATE Enrollment
SET    ProgressPercent = 100
WHERE  CourseID = 3;

SELECT EnrollmentID, Action,
       OldProgress, NewProgress
FROM   dbo.EnrollmentAudit
ORDER  BY AuditID;
GO

CREATE OR ALTER TRIGGER dbo.trg_enroll_needs_lesson
ON dbo.Enrollment
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1
        FROM   (SELECT DISTINCT CourseID FROM inserted) i
        WHERE  NOT EXISTS (SELECT 1 FROM dbo.Lesson l
                           WHERE  l.CourseID = i.CourseID))
        THROW 50002, 'Course has no lessons yet.', 1;
END;
GO
DELETE FROM Lesson WHERE CourseID = 4;  
INSERT INTO Enrollment (StudentID, CourseID)
VALUES (6, 4);                        
GO
