drop DATABASE forviews;
CREATE DATABASE forViews;
use forViews;
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);
 
INSERT INTO Employee VALUES
(101, 'Rahul', 25, 'IT', 45000, 'Bangalore'),
(102, 'Priya', 28, 'HR', 35000, 'Chennai'),
(103, 'Arjun', 30, 'IT', 60000, 'Bangalore'),
(104, 'Sneha', 26, 'Finance', 40000, 'Mumbai'),
(105, 'Kiran', 35, 'Sales', 55000, 'Hyderabad'),
(106, 'Divya', 24, 'HR', 30000, 'Bangalore'),
(107, 'Ravi', 32, 'Finance', 65000, 'Mumbai'),
(108, 'Anjali', 29, 'IT', 50000, 'Chennai'),
(109, 'Manoj', 27, 'Sales', 42000, 'Hyderabad'),
(110, 'Pooja', 31, 'IT', 70000, 'Bangalore');
desc employee;
CREATE view emp_vew as SELECT  emp_id, emp_name,department from  employee;
select * from emp_vew ;

delete from emp_vew where emp_id=101 ;
select * from emp_vew ;
select * from employee; -- id 101 is deleted

create VIEW emp_view2 as SELECT emp_id, emp_name
FROM employee;

GRANT SELECT ON emp_view2 TO 'root'@'localhost';
GRANT UPDATE ON emp_view2 TO 'root'@'localhost';
REVOKE DELETE ON emp_view2 from 'root'@'localhost';

DELETE FROM emp_view2 where emp_id = 102;
select * from emp_view2;

