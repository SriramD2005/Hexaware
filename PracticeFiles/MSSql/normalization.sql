CREATE TABLE EmpProject (
    EmpID       INT,
    ProjectID   INT,
    EmpName     NVARCHAR(50),
    ProjectName NVARCHAR(80),
    HoursWorked INT,
    PRIMARY KEY (EmpID, ProjectID)
);

CREATE TABLE dbo.Student (
    StudentID      INT IDENTITY(1,1) PRIMARY KEY,
    FirstName      NVARCHAR(50)  NOT NULL,
    LastName       NVARCHAR(50)  NOT NULL,
    Email          NVARCHAR(100) NOT NULL UNIQUE,
    EnrollmentDate DATE,
    Country        NVARCHAR(50));
 
CREATE TABLE dbo.Instructor (
    InstructorID  INT IDENTITY(1,1) PRIMARY KEY,
    FirstName     NVARCHAR(50),  LastName NVARCHAR(50),
    ExpertiseArea NVARCHAR(80),  Rating   DECIMAL(3,2));
 
CREATE TABLE dbo.Cours (
    CourseID     INT IDENTITY(1,1) PRIMARY KEY,
    Title        NVARCHAR(150) NOT NULL,
    InstructorID INT REFERENCES dbo.Instructor(InstructorID),
    Price        DECIMAL(10,2) CHECK (Price >= 0),
    Level        NVARCHAR(20));
