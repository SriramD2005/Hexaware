drop table emprestrict;
drop table deptrestrict;
CREATE TABLE DeptRestrict (
 dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE EmpRestrict (
 eid INT PRIMARY KEY, name VARCHAR(100), dept_id INT,
 CONSTRAINT fk_er_dept FOREIGN KEY (dept_id)
 REFERENCES DeptRestrict(dept_id)
 ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;
INSERT INTO DeptRestrict VALUES (10,'Engineering'),(20,'QA');
INSERT INTO EmpRestrict VALUES
 (1,'Rahul',10),(2,'Priya',20),(3,'Meera',NULL);

 SELECT * from emprestrict;
 select * from deptrestrict;

 start transaction;
 update emprestrict set dept_id = 20 where eid = 1;
 delete from deptrestrict where dept_id = 10;
 SELECT * from emprestrict;
 select * from deptrestrict;
rollback;