-- CareerHub: queries (tasks 5 to 20)
USE CareerHub;
GO

-- 5. Application count for every job
SELECT j.JobTitle, COUNT(a.ApplicationID) AS ApplicationCount
FROM Jobs j
LEFT JOIN Applications a ON a.JobID = j.JobID
GROUP BY j.JobID, j.JobTitle;

-- 6. Jobs within a salary range
DECLARE @MinSalary DECIMAL(10,2) = 60000, @MaxSalary DECIMAL(10,2) = 85000;
SELECT j.JobTitle, c.CompanyName, j.JobLocation, j.Salary
FROM Jobs j
JOIN Companies c ON c.CompanyID = j.CompanyID
WHERE j.Salary BETWEEN @MinSalary AND @MaxSalary;

-- 7. Application history of one applicant
DECLARE @ApplicantID INT = 1;
SELECT j.JobTitle, c.CompanyName, a.ApplicationDate
FROM Applications a
JOIN Jobs j ON j.JobID = a.JobID
JOIN Companies c ON c.CompanyID = j.CompanyID
WHERE a.ApplicantID = @ApplicantID;

-- 8. Average salary, ignoring zero salary
SELECT AVG(Salary) AS AverageSalary FROM Jobs WHERE Salary > 0;

-- 9. Company with the most job listings (ties included)
SELECT TOP 1 WITH TIES c.CompanyName, COUNT(*) AS JobCount
FROM Companies c
JOIN Jobs j ON j.CompanyID = c.CompanyID
GROUP BY c.CompanyID, c.CompanyName
ORDER BY COUNT(*) DESC;

-- 10. Applicants with 3+ years who applied to companies in a city (CityX)
DECLARE @CityX VARCHAR(100) = 'Chennai';
SELECT DISTINCT p.ApplicantID, p.FirstName, p.LastName
FROM Applicants p
JOIN Applications a ON a.ApplicantID = p.ApplicantID
JOIN Jobs j ON j.JobID = a.JobID
JOIN Companies c ON c.CompanyID = j.CompanyID
WHERE c.Location = @CityX AND p.ExperienceYears >= 3;

-- 11. Distinct job titles paying 60,000 to 80,000
SELECT DISTINCT JobTitle FROM Jobs WHERE Salary BETWEEN 60000 AND 80000;

-- 12. Jobs with no applications
SELECT j.JobID, j.JobTitle
FROM Jobs j
WHERE NOT EXISTS (SELECT 1 FROM Applications a WHERE a.JobID = j.JobID);

-- 13. Applicants with the companies and positions applied for
SELECT p.FirstName, p.LastName, c.CompanyName, j.JobTitle
FROM Applicants p
JOIN Applications a ON a.ApplicantID = p.ApplicantID
JOIN Jobs j ON j.JobID = a.JobID
JOIN Companies c ON c.CompanyID = j.CompanyID;

-- 14. Job count for every company
SELECT c.CompanyName, COUNT(j.JobID) AS JobCount
FROM Companies c
LEFT JOIN Jobs j ON j.CompanyID = c.CompanyID
GROUP BY c.CompanyID, c.CompanyName;

-- 15. All applicants, including those who have not applied
SELECT p.FirstName, p.LastName, c.CompanyName, j.JobTitle
FROM Applicants p
LEFT JOIN Applications a ON a.ApplicantID = p.ApplicantID
LEFT JOIN Jobs j ON j.JobID = a.JobID
LEFT JOIN Companies c ON c.CompanyID = j.CompanyID;

-- 16. Companies with a job above the average salary
SELECT DISTINCT c.CompanyName
FROM Companies c
JOIN Jobs j ON j.CompanyID = c.CompanyID
WHERE j.Salary > (SELECT AVG(Salary) FROM Jobs);

-- 17. Applicant names with city and state
SELECT FirstName, LastName, CONCAT(City, ', ', State) AS CityState
FROM Applicants;

-- 18. Developer or Engineer jobs
SELECT * FROM Jobs
WHERE JobTitle LIKE '%Developer%' OR JobTitle LIKE '%Engineer%';

-- 19. Applicants and jobs, including unmatched ones on both sides
SELECT p.FirstName, p.LastName, j.JobTitle
FROM Applicants p
FULL OUTER JOIN Applications a ON a.ApplicantID = p.ApplicantID
FULL OUTER JOIN Jobs j ON j.JobID = a.JobID;

-- 20. Applicants with more than 2 years paired with companies in a city
DECLARE @City VARCHAR(100) = 'Chennai';
SELECT p.FirstName, p.LastName, c.CompanyName
FROM Applicants p
CROSS JOIN Companies c
WHERE c.Location = @City AND p.ExperienceYears > 2;