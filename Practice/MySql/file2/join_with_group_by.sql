SELECT * from employee;
SELECT e.name, d.dept_name 
FROM employee as e LEFT JOIN department as d on e.dept_id = d.dept_id
ORDER BY e.salary DESC; 