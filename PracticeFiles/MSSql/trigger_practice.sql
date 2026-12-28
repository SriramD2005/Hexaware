drop TABLE if EXISTS course;
CREATE TABLE Course (
    CourseID  INT PRIMARY KEY,
    Title     VARCHAR(50),
    Fee       DECIMAL(10,2),
    SeatsLeft INT
);
DROP TABLE if EXISTS student;
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(50)
);
drop TABLE if EXISTS Enrollment;
CREATE TABLE Enrollment (
    EnrollmentID INT IDENTITY PRIMARY KEY,
    StudentID    INT REFERENCES Student(StudentID),
    CourseID     INT REFERENCES Course(CourseID),
    Progress     INT DEFAULT 0
);
drop TABLE if EXISTS EnrollmentAudit;
CREATE TABLE EnrollmentAudit (
    AuditID      INT IDENTITY PRIMARY KEY,
    EnrollmentID INT,
    Action       VARCHAR(10),
    OldProgress  INT,
    NewProgress  INT,
    ChangedOn    DATETIME DEFAULT GETDATE()
);

INSERT INTO Course VALUES
(1, 'SQL Server', 5000, 2),
(2, 'MongoDB',    4000, 1),
(3, 'Python',     3000, 5);

INSERT INTO Student VALUES (1, 'Anu'), (2, 'Ravi'), (3, 'Meena');

GO
CREATE or ALTER TRIGGER insert_audit
ON Enrollment AFTER INSERT
AS BEGIN
    INSERT into EnrollmentAudit(EnrollmentID, Action, NewProgress)
    SELECT i.EnrollmentID, 'INSERT', i.Progress FROM inserted as i;
END;
GO
INSERT INTO Enrollment (StudentID, CourseID, Progress) VALUES
(1, 1, 40), (2, 1, 100), (3, 2, 20);
select * from Enrollment;
GO

CREATE OR ALTER TRIGGER update_audit
ON Enrollment AFTER UPDATE
AS BEGIN
    INSERT into EnrollmentAudit(EnrollmentID, Action, OldProgress, NewProgress)
    SELECT i.EnrollmentID, 'UPDATE', d.Progress, i.Progress
    FROM inserted as i join deleted AS d on i.EnrollmentID = d.EnrollmentID;
END;
GO
UPDATE Enrollment SET Progress = 30 WHERE StudentID = 1;
SELECT * FROM EnrollmentAudit;