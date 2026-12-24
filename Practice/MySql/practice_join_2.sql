-- q13
SELECT * FROM projects;
SELECT e.name, d.dept_name, p.project_name
FROM employee as e join department as d ON e.dept_id = d.dept_id
JOIN projects as p on d.dept_id =  p.dept_id;

SELECT e.name, d.dept_name, p.project_name
FROM employee as e join department as d JOIN projects as p
ON p.dept_id = d.dept_id and e.dept_id = d.dept_id;

-- q14

SELECT e.name, d.dept_name, p.project_name
FROM department as d JOIN projects as p ON d.dept_id = p.dept_id
RIGHT JOIN employee as e ON d.dept_id = e.dept_id;


