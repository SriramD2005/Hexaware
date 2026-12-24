SELECT name, salary FROM Employee
WHERE salary BETWEEN 30000 AND 50000;

SELECT name, designation FROM Employee
WHERE designation IN ('Manager','Tester');

SELECT name FROM Employee WHERE name LIKE 'S%';
SELECT name FROM Employee WHERE name LIKE '%a';
SELECT name FROM Employee WHERE name LIKE '%ra%';
SELECT name FROM Employee WHERE name LIKE '_a%';

SELECT name, joining_date FROM Employee
WHERE joining_date >= '2022-01-01'
  AND joining_date < '2023-01-01';


  SELECT name FROM Employee WHERE email IS NULL;
SELECT name FROM Employee WHERE dept_id IS NOT NULL;

SELECT name, COALESCE(email, 'Not provided') AS contact
FROM Employee WHERE eid = 5;

SELECT UPPER(name), CHAR_LENGTH(name),
       CONCAT(name, ' - ', designation) AS label
FROM Employee WHERE eid = 3;

SELECT ROUND(salary * 1.075, 2) AS proposed_salary,
       YEAR(joining_date) AS joined_year
FROM Employee WHERE eid = 3;
SELECT CURRENT_DATE();

SELECT name, salary FROM Employee
ORDER BY salary DESC;

SELECT name, designation, salary FROM Employee
ORDER BY designation ASC, salary DESC, eid ASC;

SELECT name, salary FROM Employee
ORDER BY salary DESC, eid ASC LIMIT 3;

SELECT eid, name FROM Employee
ORDER BY eid LIMIT 2 OFFSET 2;

SELECT DISTINCT designation FROM Employee
ORDER BY designation;

START TRANSACTION;
SELECT eid,name,salary FROM Employee WHERE eid=3;
UPDATE Employee SET salary=50000 WHERE eid=3;
SELECT eid,name,salary FROM Employee WHERE eid=3;
ROLLBACK;

START TRANSACTION;
UPDATE Employee
SET age=29, salary=55000, designation='Senior Tester'
WHERE eid=4;
SELECT * FROM Employee WHERE eid=4;
ROLLBACK;

START TRANSACTION;
UPDATE Employee SET salary=salary+5000
WHERE designation='Developer';
SELECT name,salary FROM Employee
WHERE designation='Developer';
ROLLBACK;