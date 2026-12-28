use PetPals;

-- small demo of recursion

WITH counting AS
(
    SELECT 1 as n
    UNION ALL
    SELECT n + 1 FROM counting
    WHERE n < 5
)
SELECT * from counting;

-- petpal's casestudy q 10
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
