-- Practice setup for SQL Server (safe to re-run)
IF DB_ID('LearningPracticeDB') IS NULL
    CREATE DATABASE LearningPracticeDB;
GO
USE LearningPracticeDB;
GO

DROP TABLE IF EXISTS QuizResult, Enrollment, Lesson, Cours, Instructor, Student;
GO

CREATE TABLE Student (
    StudentID    INT PRIMARY KEY,
    FirstName    VARCHAR(50) NOT NULL
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY,
    FirstName    VARCHAR(50) NOT NULL
);

-- Named "Cours" to match your queries
CREATE TABLE Cours (
    CourseID     INT PRIMARY KEY,
    Title        VARCHAR(100) NOT NULL,
    [Level]      VARCHAR(20)  NOT NULL,
    Price        DECIMAL(8,2) NOT NULL,
    InstructorID INT NULL REFERENCES Instructor(InstructorID)
);

CREATE TABLE Lesson (
    LessonID        INT PRIMARY KEY,
    CourseID        INT NOT NULL REFERENCES Cours(CourseID),
    DurationMinutes INT NOT NULL
);

CREATE TABLE Enrollment (
    EnrollmentID    INT PRIMARY KEY,
    StudentID       INT NOT NULL REFERENCES Student(StudentID),
    CourseID        INT NOT NULL REFERENCES Cours(CourseID),
    ProgressPercent INT NOT NULL CHECK (ProgressPercent BETWEEN 0 AND 100),
    UNIQUE (StudentID, CourseID)
);

CREATE TABLE QuizResult (
    QuizResultID INT PRIMARY KEY,
    StudentID    INT NOT NULL REFERENCES Student(StudentID),
    CourseID     INT NOT NULL REFERENCES Cours(CourseID),
    Score        INT NOT NULL
);
GO

INSERT INTO Student VALUES
(1,'Arun'), (2,'Priya'), (3,'Karthik'), (4,'Divya'), (5,'Rahul');

INSERT INTO Instructor VALUES
(1,'Meena'), (2,'Suresh'), (3,'Anita');          -- Anita has no courses

INSERT INTO Cours VALUES
(1,'SQL Basics',      'Beginner',      999.00, 1),
(2,'Python',          'Intermediate', 1499.00, 1),
(3,'Web Development', 'Beginner',     1999.00, 2),
(4,'Cloud Intro',     'Beginner',      799.00, NULL);  -- no instructor, no lessons

INSERT INTO Lesson VALUES
(1,1,20), (2,1,30), (3,1,40),
(4,2,25), (5,2,35),
(6,3,45), (7,3,15);

INSERT INTO Enrollment VALUES
(1,1,1,100), (2,2,1,60), (3,1,2,40),
(4,3,3,100), (5,4,3,100), (6,2,4,0);

INSERT INTO QuizResult VALUES
(1,1,1,85),
(2,2,1,55), (3,2,1,72),                          -- two attempts
(4,3,3,90);
GO

IF DATABASE_PRINCIPAL_ID('ReportReader') IS NULL
    CREATE ROLE ReportReader;
GO