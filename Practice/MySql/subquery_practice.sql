select * from employee;
SELECT * from department;
-- q3
SELECT name from employee
WHERE salary > (select salary from employee where name = 'Rahul');

-- q5
SELECT name from employee
WHERE dept_id in (select dept_id from department where dept_name in ('Operations', 'Engineering'));

-- q7
SELECT name from employee
WHERE salary > ANY (select salary from employee 
WHERE dept_id = (select dept_id from department where dept_name = 'Operations'));

-- q9
SELECT salary from employee
WHERE salary < (select max(salary) from employee)
LIMIT 1;

SELECT MAX(salary) FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee);

-- q18

SELECT name from employee
WHERE dept_id = (select dept_id FROM department 
WHERE dept_id = 
(select dept_id from employee where name = 'Priya'));

SELECT name
FROM employee
WHERE dept_id = (
    SELECT dept_id
    FROM employee
    WHERE name = 'Priya'
);

-- q19
-- select dept_id from employee;
SELECT dept_name from department
where dept_id not in (select dept_id from employee where dept_id is not null);

-- q20
SELECT e.name from employee as e
where salary > (select avg(salary) from employee where dept_id = e.dept_id);
