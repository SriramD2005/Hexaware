use learnTrackDB;
-- drop database learnTrackDB;
IF DB_ID(N'learnTrackDB') = null
    BEGIN
    CREATE DATABASE learnTrackDB ON
    PRIMARY(
        NAME = learnTrackDB_Data,
        FILENAME = 'C:\coding\Hexaware\PracticeFiles\LearningPlatform\learnTrackDbData',
        SIZE = 64MB
    )
    LOG ON(
        NAME = learnTrackDB_Log,
        FILENAME = 'C:\coding\Hexaware\PracticeFiles\LearningPlatform\learnTrackDBLog',
        SIZE = 32MB
    )
    END;
go
CREATE TABLE dbo.Student (
    StudentID      INT PRIMARY KEY IDENTITY(1,1),
    FirstName      NVARCHAR(50)  NOT NULL,
    LastName       NVARCHAR(50)  NOT NULL,
    Email          NVARCHAR(100) NOT NULL,
    EnrollmentDate DATE,
    Country        NVARCHAR(50)
);
GO
CREATE TABLE Cours (
    CourseID INT PRIMARY KEY,
    Title    VARCHAR(200) NOT NULL,
    Price    DECIMAL(10,2) NOT NULL
             CHECK (Price >= 0)
);
CREATE TABLE Lesson (
    LessonID      INT PRIMARY KEY,
    CourseID      INT NOT NULL REFERENCES Cours(CourseID),
    SequenceOrder INT NOT NULL,
    CONSTRAINT UQ_Lesson_Seq UNIQUE (CourseID, SequenceOrder)
);
CREATE TABLE Enrollment (
    EnrollmentID INT IDENTITY PRIMARY KEY,
    StudentID INT NOT NULL REFERENCES Student(StudentID),
    CourseID  INT NOT NULL REFERENCES Cours(CourseID),
    ProgressPercent DECIMAL(5,2) NOT NULL DEFAULT 0
        CHECK (ProgressPercent BETWEEN 0 AND 100),
    CONSTRAINT UQ_Enrollment UNIQUE (StudentID, CourseID)
);
