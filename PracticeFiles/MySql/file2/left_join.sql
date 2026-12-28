use employeedb;
select * from department;
desc employee;
select emp.name, dept.dept_name from department as dept left join employee as emp on dept.dept_id = emp.dept_id;