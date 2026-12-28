-- PetPals: practice problems (tasks 5 to 20)
USE PetPals;
GO

-- 5. Available pets
SELECT Name, Age, Breed, Type FROM Pets WHERE AvailableForAdoption = 1;

-- 6. Participants of a given event
DECLARE @EventID INT = 1;
SELECT e.EventName, p.ParticipantName, p.ParticipantType
FROM Participants p
JOIN AdoptionEvents e ON e.EventID = p.EventID
WHERE e.EventID = @EventID;
GO

-- 7. Procedure to update shelter information
CREATE OR ALTER PROCEDURE UpdateShelter
    @ShelterID INT,
    @Name      VARCHAR(100),
    @Location  VARCHAR(200)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Shelters WHERE ShelterID = @ShelterID)
        THROW 50001, 'Invalid shelter ID.', 1;

    UPDATE Shelters
    SET Name = @Name, Location = @Location
    WHERE ShelterID = @ShelterID;
END
GO
EXEC UpdateShelter @ShelterID = 4, @Name = 'New Hope Home', @Location = 'Mumbai';
GO

-- 8. Total donation amount per shelter
SELECT s.Name, COALESCE(SUM(d.DonationAmount), 0) AS TotalDonation
FROM Shelters s
LEFT JOIN Donations d ON d.ShelterID = s.ShelterID
GROUP BY s.ShelterID, s.Name;

-- 9. Pets without an owner
SELECT Name, Age, Breed, Type FROM Pets WHERE OwnerID IS NULL;

-- 10. Total donation per month-year, including empty months
;WITH Months AS (
    SELECT DATEFROMPARTS(YEAR(MIN(DonationDate)), MONTH(MIN(DonationDate)), 1) AS MonthStart,
           MAX(DonationDate) AS LastDate
    FROM Donations
    UNION ALL
    SELECT DATEADD(MONTH, 1, MonthStart), LastDate
    FROM Months
    WHERE DATEADD(MONTH, 1, MonthStart) <= LastDate
)
SELECT FORMAT(m.MonthStart, 'MMMM yyyy') AS MonthYear,
       COALESCE(SUM(d.DonationAmount), 0) AS TotalDonation
FROM Months m
LEFT JOIN Donations d
       ON d.DonationDate >= m.MonthStart
      AND d.DonationDate < DATEADD(MONTH, 1, m.MonthStart)
GROUP BY m.MonthStart
ORDER BY m.MonthStart
OPTION (MAXRECURSION 0);

-- 11. Breeds of pets aged 1 to 3, or older than 5
SELECT DISTINCT Breed FROM Pets WHERE Age BETWEEN 1 AND 3 OR Age > 5;

-- 12. Available pets and their shelters
SELECT p.Name AS PetName, s.Name AS ShelterName
FROM Pets p
JOIN Shelters s ON s.ShelterID = p.ShelterID
WHERE p.AvailableForAdoption = 1;

-- 13. Participants in events organised by shelters in a city
DECLARE @City VARCHAR(200) = 'Chennai';
SELECT COUNT(p.ParticipantID) AS TotalParticipants
FROM Participants p
JOIN AdoptionEvents e ON e.EventID = p.EventID
JOIN Shelters s ON s.ShelterID = e.ShelterID
WHERE s.Location = @City;

-- 14. Unique breeds for ages 1 to 5
SELECT DISTINCT Breed FROM Pets WHERE Age BETWEEN 1 AND 5;

-- 15. Pets not adopted
SELECT p.* FROM Pets p
WHERE NOT EXISTS (SELECT 1 FROM Adoption a WHERE a.PetID = p.PetID);

-- 16. Adopted pets with adopter names
SELECT p.Name AS PetName, u.UserName AS Adopter
FROM Adoption a
JOIN Pets p ON p.PetID = a.PetID
JOIN Users u ON u.UserID = a.UserID;

-- 17. Count of available pets in each shelter
SELECT s.Name, COUNT(p.PetID) AS AvailablePets
FROM Shelters s
LEFT JOIN Pets p ON p.ShelterID = s.ShelterID AND p.AvailableForAdoption = 1
GROUP BY s.ShelterID, s.Name;

-- 18. Pairs of pets in the same shelter with the same breed
SELECT a.Name AS Pet1, b.Name AS Pet2, a.Breed, a.ShelterID
FROM Pets a
JOIN Pets b ON a.ShelterID = b.ShelterID
           AND a.Breed = b.Breed
           AND a.PetID < b.PetID;

-- 19. All shelter and event combinations
SELECT s.Name, e.EventName
FROM Shelters s
CROSS JOIN AdoptionEvents e;

-- 20. Shelter with the most adopted pets
SELECT TOP 1 WITH TIES s.Name, COUNT(*) AS AdoptedPets
FROM Adoption a
JOIN Pets p ON p.PetID = a.PetID
JOIN Shelters s ON s.ShelterID = p.ShelterID
GROUP BY s.ShelterID, s.Name
ORDER BY COUNT(*) DESC;