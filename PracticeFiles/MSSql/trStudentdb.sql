
CREATE DATABASE StudentDB;
GO

USE StudentDB;
GO

-- 2. CREATE STUDENT TABLE

CREATE TABLE Student (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT
);
GO

-- 3. CREATE COURSE TABLE


CREATE TABLE Course (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    CourseName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
GO

-- 4. CREATE LESSON TABLE

CREATE TABLE Lesson (
    LessonID INT PRIMARY KEY IDENTITY(1,1),
    CourseID INT NOT NULL,
    LessonName VARCHAR(100) NOT NULL,

    FOREIGN KEY (CourseID)
        REFERENCES Course(CourseID)
);
GO

-- 5. CREATE ENROLLMENT TABLE

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrolledOn DATE NOT NULL,
    ProgressPercent INT DEFAULT 0,

    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),

    FOREIGN KEY (CourseID)
        REFERENCES Course(CourseID),

    CONSTRAINT UQ_Student_Course
        UNIQUE (StudentID, CourseID)
);
GO

-- 6. CREATE PAYMENT TABLE

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    EnrollmentID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaidOn DATE NOT NULL,

    FOREIGN KEY (EnrollmentID)
        REFERENCES Enrollment(EnrollmentID),

    CONSTRAINT UQ_Payment_Enrollment
        UNIQUE (EnrollmentID)
);
GO

-- 7. INSERT SAMPLE DATA

INSERT INTO Student (StudentName, Email, Age)
VALUES
('Arun', 'arun@gmail.com', 21),
('Bala', 'bala@gmail.com', 22),
('Kumar', 'kumar@gmail.com', 20);

INSERT INTO Course (CourseName, Price)
VALUES
('Python Programming', 5000),
('Java Programming', 7000),
('SQL Server', 3000);

INSERT INTO Lesson (CourseID, LessonName)
VALUES
(1, 'Python Basics'),
(1, 'OOP in Python'),
(2, 'Java Basics'),
(2, 'Collections'),
(3, 'SQL Fundamentals');
GO

-- 8. STORED PROCEDURE: ENROLL STUDENT

CREATE OR ALTER PROCEDURE dbo.sp_enroll_student
    @StudentID INT,
    @CourseID INT,
    @EnrollmentID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY

        IF NOT EXISTS (
            SELECT 1
            FROM Student
            WHERE StudentID = @StudentID
        )
            THROW 50004, 'Student not found.', 1;

        IF NOT EXISTS (
            SELECT 1
            FROM Course
            WHERE CourseID = @CourseID
        )
            THROW 50001, 'Course not found.', 1;

        IF NOT EXISTS (
            SELECT 1
            FROM Lesson
            WHERE CourseID = @CourseID
        )
            THROW 50002, 'Course has no lessons yet.', 1;

        IF EXISTS (
            SELECT 1
            FROM Enrollment
            WHERE StudentID = @StudentID
              AND CourseID = @CourseID
        )
            THROW 50005, 'Student already enrolled.', 1;

        BEGIN TRAN;

        INSERT INTO Enrollment
            (StudentID, CourseID, EnrolledOn, ProgressPercent)
        VALUES
            (@StudentID, @CourseID, CAST(GETDATE() AS DATE), 0);

        SET @EnrollmentID = SCOPE_IDENTITY();

        INSERT INTO Payment
            (EnrollmentID, Amount, PaidOn)
        SELECT
            @EnrollmentID,
            Price,
            CAST(GETDATE() AS DATE)
        FROM Course
        WHERE CourseID = @CourseID;

        COMMIT;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK;

        THROW;

    END CATCH
END;
GO

-- 9. EXECUTE STORED PROCEDURE

DECLARE @EnrollmentID INT;

EXEC dbo.sp_enroll_student
    @StudentID = 1,
    @CourseID = 1,
    @EnrollmentID = @EnrollmentID OUTPUT;

SELECT @EnrollmentID AS EnrollmentID;
GO

-- 10. VERIFY ALL TABLES

SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Lesson;
SELECT * FROM Enrollment;
SELECT * FROM Payment;
GO