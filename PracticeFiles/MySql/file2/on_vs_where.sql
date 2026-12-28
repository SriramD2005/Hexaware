SELECT d.dept_name, e.name, e.salary
FROM department d
LEFT JOIN employee e
 ON d.dept_id = e.dept_id AND e.salary >= 60000
-- WHERE e.salary >= 60000 
ORDER BY d.dept_id, e.eid;