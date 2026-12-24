-- ALTER TABLE victim ADD COLUMN age int;
-- ALTER TABLE suspect ADD COLUMN age int;

-- q 10
SELECT incidenttype
FROM crime AS c
JOIN victim AS v ON c.crimeid = v.crimeid
JOIN suspect AS s ON c.crimeid = s.crimeid
WHERE v.age IN (30, 35)
   OR s.age IN (30, 35);

 -- q11
 SELECT name from victim
 where crimeid = (select crimeid from crime where incidenttype = 'Robbery')
 UNION
 SELECT name from suspect
 where crimeid = (select crimeid from crime where incidenttype = 'Robbery');

-- q5
SELECT name, age as a from suspect
UNION
SELECT name, age as a from victim
ORDER BY a desc;

-- q6
SELECT avg(a)
FROM
(SELECT age as a from suspect
UNION
SELECT age as a from victim);
