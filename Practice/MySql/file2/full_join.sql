-- mysql doesn't have full join
use employeedb;
SELECT e.name, d.dept_name FROM employee as e LEFT JOIN department as d ON e.dept_id = d.dept_id
UNION
SELECT e.name, d.dept_name FROM employee as e RIGHT JOIN department as d ON e.dept_id = d.dept_id;