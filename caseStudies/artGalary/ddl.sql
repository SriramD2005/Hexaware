-- Virtual Art Gallery: database and tables
IF DB_ID('VirtualArtGallery') IS NULL
    CREATE DATABASE VirtualArtGallery;
GO
USE VirtualArtGallery;
GO

IF OBJECT_ID('Artists', 'U') IS NULL
CREATE TABLE Artists (
    ArtistID    INT PRIMARY KEY,
    Name        VARCHAR(255) NOT NULL,
    Biography   VARCHAR(MAX),
    Nationality VARCHAR(100)
);

IF OBJECT_ID('Categories', 'U') IS NULL
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL
);

IF OBJECT_ID('Artworks', 'U') IS NULL
CREATE TABLE Artworks (
    ArtworkID   INT PRIMARY KEY,
    Title       VARCHAR(255) NOT NULL,
    ArtistID    INT REFERENCES Artists(ArtistID),
    CategoryID  INT REFERENCES Categories(CategoryID),
    [Year]      INT,
    Description VARCHAR(MAX),
    ImageURL    VARCHAR(255)
);

IF OBJECT_ID('Exhibitions', 'U') IS NULL
CREATE TABLE Exhibitions (
    ExhibitionID INT PRIMARY KEY,
    Title        VARCHAR(255) NOT NULL,
    StartDate    DATE,
    EndDate      DATE,
    Description  VARCHAR(MAX)
);

IF OBJECT_ID('ExhibitionArtworks', 'U') IS NULL
CREATE TABLE ExhibitionArtworks (
    ExhibitionID INT REFERENCES Exhibitions(ExhibitionID),
    ArtworkID    INT REFERENCES Artworks(ArtworkID),
    PRIMARY KEY (ExhibitionID, ArtworkID)
);
GO