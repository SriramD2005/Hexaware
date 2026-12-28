-- mysql doesn't have full join
use employeedb;
SELECT e.name, d.dept_name FROM employee as e CROSS JOIN department as d;

-- OR

SELECT e.name, d.dept_name FROM employee as e JOIN department as d;