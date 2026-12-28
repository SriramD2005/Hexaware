-- q13
SELECT name as lname from suspect
where name in (select name from victim);

-- q14
SELECT c.incidenttype, v.name as victim_name, s.name as suspect_name
FROM crime as c join victim as v on c.crimeid = v.crimeid
join suspect as s on c.crimeid = s.crimeid;

-- q15
SELECT c.incidenttype
FROM crime as c
where crimeid in
(
    select s1.crimeid from suspect as s1 where age > any 
    (
        SELECT age from victim as v where s1.crimeid = v.crimeid 
    )
);

-- q16
SELECT DISTINCT s1.name
FROM suspect AS s1
WHERE (
    SELECT COUNT(*)
    FROM suspect AS s2
    WHERE s2.name = s1.name
) > 1;

-- q17
SELECT crimeid, incidenttype
from crime as c
WHERE not EXISTS (select 1 from suspect as s where c.crimeid = s.crimeid);

-- q18 doubt verify
SELECT crimeid, incidenttype
from crime
where incidenttype = 'Homicide' or incidenttype = 'Robbery';

-- q19
SELECT c.crimeid, IFNULL(s.name, 'no suspect') -- forgot ifnull and coallesce
from crime as c left join suspect as s
on c.crimeid = s.crimeid;

-- q20
select name
from suspect
where crimeid in (select crimeid from crime where incidenttype in ( 'Robbery', 'Assault'));
