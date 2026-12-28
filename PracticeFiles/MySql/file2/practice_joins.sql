SELECT * FROM employee;
SELECT * FROM department;
SELECT e.name, d.dept_name 
FROM employee as e INNER JOIN department as d on e.dept_id = d.dept_id;

-- Q2
SELECT e.name, d.dept_name 
FROM employee as e LEFT JOIN department as d on e.dept_id = d.dept_id;

-- q3
SELECT d.dept_name
FROM employee as e RIGHT JOIN department as d on e.dept_id = d.dept_id;

-- q4
SELECT name
FROM employee where dept_id IS NULL;

-- q5

SELECT d.dept_name
FROM department as d LEFT JOIN employee as e 
on d.dept_id = e.dept_id
GROUP BY d.dept_id
HAVING COUNT(e.dept_id) = 0;

-- q6

SELECT e.name, d.dept_name
FROM department as d LEFT JOIN employee as e
on d.dept_id = e.dept_id
UNION
SELECT e.name, d.dept_name
FROM department as d RIGHT JOIN employee as e
on d.dept_id = e.dept_id;

-- q7
SELECT e.name, d.dept_name
FROM department as d JOIN employee as e
on d.dept_id = e.dept_id
and d.dept_name = 'Engineering';

-- q9 (changing it to show employee and all designation combinations)
select e1.name, e2.designation
from employee as e2 join employee as e1;

-- q10
SELECT d.dept_name, e.name, e.salary
FROM department as d LEFT JOIN employee as e
on d.dept_id = e.dept_id AND e.salary >= 60000;

-- q11
SELECT d.dept_name, COUNT(e.eid)
FROM employee as e RIGHT JOIN department AS d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id;

-- q12
SELECT d.dept_name, AVG(e.salary)
FROM employee as e RIGHT JOIN department AS d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id;

-- q13
SELECT d.dept_name, COUNT(e.eid)
FROM employee as e RIGHT JOIN department AS d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id
HAVING COUNT(e.eid) >= 2;

-- q14
SELECT d.dept_name, IFNULL(SUM(e.salary), 0)
FROM employee as e RIGHT JOIN department AS d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id;
