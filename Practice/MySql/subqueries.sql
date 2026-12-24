SELECT * FROM employee
WHERE salary = (
 SELECT MAX(salary) FROM employee
);

-- to check whether a department got employees
SELECT dept_name FROM department as d
WHERE EXISTS (select 1 FROM employee as e WHERE e.dept_id = d.dept_id);

-- any keyword

SELECT name, salary, dept_id from employee
WHERE salary < ANY (select salary from employee WHERE dept_id = "10");
-- AND dept_id != 30;

-- all
SELECT name, salary FROM employee
WHERE salary > ALL (
 SELECT salary FROM employee
 WHERE dept_id = 10
);

SELECT name, salary FROM employee
WHERE salary > (
 SELECT AVG(salary) FROM employee
 WHERE dept_id = (
 SELECT dept_id FROM department
 WHERE dept_name = 'IT'
 )
);
