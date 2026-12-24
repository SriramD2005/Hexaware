desc crime;
desc victim;
desc suspect;

-- q1
SELECT *
FROM crime
WHERE status = 'Open';

-- q2
SELECT COUNT(*) AS total_incidents
FROM crime;

-- Q3
select DISTINCT(incidenttype) from crime;

SELECT * from crime
WHERE incidentdate BETWEEN '2023-09-01' and '2023-09-10';

SELECT v.name, s.name
FROM victim as v join suspect as s
ON v.crimeid = s.crimeid;

-- q7
select incidenttype, count(*)
from crime
GROUP BY incidenttype, status
HAVING status = 'open';

SELECT incidenttype, COUNT(*) AS incident_count
FROM crime
WHERE status = 'open'
GROUP BY incidenttype;

-- q8
SELECT name from victim
where name like "%Doe%"
UNION
SELECT name FROM suspect
where name like "%Doe%";

-- q9
SELECT name from victim join crime on crime.crimeid = victim.crimeid
where status is not NULL
UNION
SELECT name from suspect join crime on crime.crimeid = suspect.crimeid
where status is not null;

