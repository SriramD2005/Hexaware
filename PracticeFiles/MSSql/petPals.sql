use PetPals;
GO
SELECT distinct Breed
FROM Pets
WHERE (Age BETWEEN 1 AND 3) 
OR (Age > 5);

--q13
SELECT s.Name as Shelter, Count(*)
FROM AdoptionEvents as e JOIN Shelters s ON e.ShelterID = s.ShelterID
JOIN Participants as p on e.EventID = p.EventID
WHERE s.[Location] = 'Chennai'
GROUP BY s.Name;

-- q18
SELECT p1.Name, p2.Name 
FROM Pets as p1
JOIN Pets as p2
ON (p1.ShelterID = p2.ShelterID)
AND (p1.Breed = p2.Breed) 
AND (p1.PetID > p2.PetID);
GO
-- q8
SELECT s.ShelterID, s.Name, coalesce(SUM(d.DonationAmount), 0)
FROM Shelters as s
left JOIN Donations as d
ON s.ShelterID = d.ShelterID
GROUP BY s.ShelterID, s.Name;

-- q20
with counts as 
(
    SELECT s.NAME as [name], COUNT(a.AdoptionID) as adoptions
    FROM Shelters as s JOIN
    Pets as p ON s.ShelterID = p.ShelterID
    JOIN Adoption as a on a.PetID = p.PetID
    GROUP BY s.ShelterID, s.Name
)
SELECT [name], adoptions FROM
counts WHERE adoptions = (select MAX(adoptions) FROM counts);

-- q20
SELECT TOP 1 WITH ties s.NAME as [name], COUNT(a.AdoptionID) as adoptions
    FROM Shelters as s JOIN
    Pets as p ON s.ShelterID = p.ShelterID
    JOIN Adoption as a on a.PetID = p.PetID
    GROUP BY s.ShelterID, s.Name
    ORDER BY adoptions DESC;

-- q15
SELECT [Name] FROM Pets as o
WHERE not exists (select 1 FROM Adoption as a 
                    where a.PetID = o.PetID
                    );

-- q10
-- RECURSION IN SQL (using CTE)
WITH dates AS
(
    SELECT DATEFROMPARTS(YEAR(MIN(DonationDate)), MONTH(MIN(DonationDate)), 1) as m,
    MAX(DonationDate) as lastDate
    FROM Donations

    UNION ALL

    SELECT DATEADD(MONTH, 1, m) as m, lastDate
    FROM dates
    WHERE DATEADD(MONTH, 1, m) <= lastDate
)
select FORMAT(d.m, 'yyyy-MM') as months, COALESCE(SUM(DonationAmount), 0)
FROM dates as d LEFT JOIN Donations
ON YEAR(d.m) = YEAR(DonationDate) AND MONTH(d.m) = MONTH(DonationDate)
group BY FORMAT(d.m, 'yyyy-MM');

-- q7
GO
CREATE or ALTER PROCEDURE addShelter(
    @shelterId int, 
    @name varchar(100),
    @loc VARCHAR(200)
) AS BEGIN
IF @shelterId IN (select shelterId from Shelters)
    BEGIN
    DECLARE @msg VARCHAR(100) = CAST(@shelterId as VARCHAR(10)) + 'is already present';
    THROW 50001, @msg, 1;
    END
SET IDENTITY_INSERT Shelters ON;
INSERT into Shelters VALUES(@shelterId, @name, @loc);
SET IDENTITY_INSERT Shelters OFF;
END;
GO