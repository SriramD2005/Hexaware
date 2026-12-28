-- CREATE DATABASE LearnTrackDB;
GO
 
USE LearnTrackDB;
GO
 
CREATE TABLE Students (
    StudentId INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    CourseName VARCHAR(100)
);
GO
 
ALTER TABLE Students ADD Email VARCHAR(150) NULL;
INSERT INTO Students (StudentId, StudentName, CourseName)
VALUES (101, 'Anu', 'Python'),
       (102, 'Ravi', 'Java'),
       (199, 'Test', 'Demo');
 
UPDATE Students
SET CourseName = 'Data Science'
WHERE StudentId = 102;          -- only Ravi
 
DELETE FROM Students
WHERE StudentId = 199;
-- dcl
GO
CREATE LOGIN Tester WITH PASSWORD = 'Apple@123';
CREATE USER Tester2 FOR LOGIN Tester;
GO
GRANT SELECT ON dbo.Students TO Tester2;
GO
SELECT USER_NAME();