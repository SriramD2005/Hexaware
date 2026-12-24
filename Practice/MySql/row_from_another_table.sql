CREATE TEMPORARY TABLE manager_names (name VARCHAR(100));
INSERT INTO manager_names(name)
select name from employee where designation = 'Manager';
select * from manager_names;
drop TEMPORARY TABLE manager_names;