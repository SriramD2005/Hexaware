CREATE DATABASE cyber_sentinal;
GO
USE cyber_sentinal;
create table Client(
    ClientId int primary key identity(1,1),
    companyName VARCHAR(100)
);

CREATE TABLE LogSource(
    SourceId int PRIMARY KEY IDENTITY(1,1),
    ClientId int,
    SourceName VARCHAR(100),
    SourceType VARCHAR(30),
    Status VARCHAR(30) DEFAULT 'Active',
    CONSTRAINT clientRef FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);

CREATE TABLE Analyst (
    AnalystID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(50),
    Email     VARCHAR(100) UNIQUE
);

CREATE TABLE SecurityEvent (
    EventID    BIGINT IDENTITY(1,1) PRIMARY KEY,
    SourceID   INT,
    EventType  VARCHAR(50),
    Severity   VARCHAR(20),
    RawMessage VARCHAR(500),
    OccurredAt DATETIME2(6) NULL,
    FOREIGN KEY (SourceID) REFERENCES LogSource(SourceID),
    INDEX idx_source_occurred (SourceID, OccurredAt)
);

CREATE TABLE CorrelationRule (
    RuleID             INT IDENTITY(1,1) PRIMARY KEY,
    RuleName           VARCHAR(100),
    PatternDescription VARCHAR(300),
    WindowSeconds      INT,
    Active             BIT DEFAULT 1
);

CREATE TABLE Incident (
    IncidentID        INT IDENTITY(1,1) PRIMARY KEY,
    ClientID          INT,
    RuleID            INT,
    Severity          VARCHAR(20),
    RaisedAt          DATETIME2(6),
    Status            VARCHAR(20) DEFAULT 'Open',
    AssignedAnalystID INT,
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID),
    FOREIGN KEY (RuleID) REFERENCES CorrelationRule(RuleID),
    FOREIGN KEY (AssignedAnalystID) REFERENCES Analyst(AnalystID)
);