-- CareerHub: database and tables
IF DB_ID('CareerHub') IS NULL
    CREATE DATABASE CareerHub;
GO
USE CareerHub;
GO

IF OBJECT_ID('Companies', 'U') IS NULL
CREATE TABLE Companies (
    CompanyID   INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName VARCHAR(100) NOT NULL,
    Location    VARCHAR(100) NOT NULL
);

IF OBJECT_ID('Jobs', 'U') IS NULL
CREATE TABLE Jobs (
    JobID          INT IDENTITY(1,1) PRIMARY KEY,
    CompanyID      INT NOT NULL REFERENCES Companies(CompanyID),
    JobTitle       VARCHAR(100) NOT NULL,
    JobDescription VARCHAR(MAX),
    JobLocation    VARCHAR(100),
    Salary         DECIMAL(10,2) NOT NULL CHECK (Salary >= 0),
    JobType        VARCHAR(20) CHECK (JobType IN ('Full-time', 'Part-time', 'Contract')),
    PostedDate     DATETIME DEFAULT GETDATE()
);

IF OBJECT_ID('Applicants', 'U') IS NULL
CREATE TABLE Applicants (
    ApplicantID     INT IDENTITY(1,1) PRIMARY KEY,
    FirstName       VARCHAR(50) NOT NULL,
    LastName        VARCHAR(50),
    Email           VARCHAR(100) NOT NULL UNIQUE,
    Phone           VARCHAR(15),
    Resume          VARCHAR(MAX),
    ExperienceYears INT DEFAULT 0 CHECK (ExperienceYears >= 0),
    City            VARCHAR(50),
    State           VARCHAR(50)
);

IF OBJECT_ID('Applications', 'U') IS NULL
CREATE TABLE Applications (
    ApplicationID   INT IDENTITY(1,1) PRIMARY KEY,
    JobID           INT NOT NULL REFERENCES Jobs(JobID),
    ApplicantID     INT NOT NULL REFERENCES Applicants(ApplicantID),
    ApplicationDate DATETIME DEFAULT GETDATE(),
    CoverLetter     VARCHAR(MAX),
    UNIQUE (JobID, ApplicantID)
);
GO