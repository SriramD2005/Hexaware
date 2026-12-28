-- PetPals: database and tables (SQL Server)
IF DB_ID('PetPals') IS NULL
    CREATE DATABASE PetPals;
GO
USE PetPals;
GO

IF OBJECT_ID('Shelters', 'U') IS NULL
CREATE TABLE Shelters (
    ShelterID INT IDENTITY(1,1) PRIMARY KEY,
    Name      VARCHAR(100) NOT NULL,
    Location  VARCHAR(200) NOT NULL
);

IF OBJECT_ID('Users', 'U') IS NULL
CREATE TABLE Users (
    UserID   INT IDENTITY(1,1) PRIMARY KEY,
    UserName VARCHAR(100) NOT NULL
);

IF OBJECT_ID('Pets', 'U') IS NULL
CREATE TABLE Pets (
    PetID                INT IDENTITY(1,1) PRIMARY KEY,
    Name                 VARCHAR(50) NOT NULL,
    Age                  INT NOT NULL CHECK (Age >= 0),
    Breed                VARCHAR(50),
    Type                 VARCHAR(30) NOT NULL,
    AvailableForAdoption BIT NOT NULL DEFAULT 1,
    ShelterID            INT FOREIGN KEY REFERENCES Shelters(ShelterID),
    OwnerID              INT NULL FOREIGN KEY REFERENCES Users(UserID)
);

IF OBJECT_ID('Donations', 'U') IS NULL
CREATE TABLE Donations (
    DonationID     INT IDENTITY(1,1) PRIMARY KEY,
    DonorName      VARCHAR(100) NOT NULL,
    DonationType   VARCHAR(10) NOT NULL CHECK (DonationType IN ('Cash', 'Item')),
    DonationAmount DECIMAL(10,2) NULL CHECK (DonationAmount > 0),
    DonationItem   VARCHAR(100) NULL,
    DonationDate   DATETIME NOT NULL DEFAULT GETDATE(),
    ShelterID      INT FOREIGN KEY REFERENCES Shelters(ShelterID)
);

IF OBJECT_ID('AdoptionEvents', 'U') IS NULL
CREATE TABLE AdoptionEvents (
    EventID   INT IDENTITY(1,1) PRIMARY KEY,
    EventName VARCHAR(100) NOT NULL,
    EventDate DATETIME NOT NULL,
    Location  VARCHAR(200) NOT NULL,
    ShelterID INT FOREIGN KEY REFERENCES Shelters(ShelterID)
);

IF OBJECT_ID('Participants', 'U') IS NULL
CREATE TABLE Participants (
    ParticipantID   INT IDENTITY(1,1) PRIMARY KEY,
    ParticipantName VARCHAR(100) NOT NULL,
    ParticipantType VARCHAR(10) NOT NULL CHECK (ParticipantType IN ('Shelter', 'Adopter')),
    EventID         INT NULL FOREIGN KEY REFERENCES AdoptionEvents(EventID)
);

IF OBJECT_ID('Adoption', 'U') IS NULL
CREATE TABLE Adoption (
    AdoptionID   INT IDENTITY(1,1) PRIMARY KEY,
    PetID        INT NOT NULL UNIQUE FOREIGN KEY REFERENCES Pets(PetID),
    UserID       INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    AdoptionDate DATETIME NOT NULL DEFAULT GETDATE()
);
GO