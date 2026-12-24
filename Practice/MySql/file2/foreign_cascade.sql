drop table empcascade;
drop table deptcascade;
CREATE TABLE DeptCascade (
 dept_id INT PRIMARY KEY
) ENGINE=InnoDB;
CREATE TABLE EmpCascade (
 eid INT PRIMARY KEY, dept_id INT NOT NULL,
 CONSTRAINT fk_ec_dept FOREIGN KEY (dept_id)
 REFERENCES DeptCascade(dept_id)
 ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
INSERT INTO DeptCascade VALUES (10),(20);
INSERT INTO EmpCascade VALUES (1,10),(2,10),(3,20);
SELECT * from deptcascade;
SELECT * FROM empcascade;

start transaction;
delete from deptcascade where dept_id = 10;
SELECT * from deptcascade;
SELECT * FROM empcascade;
rollback;

start transaction;
update deptcascade set dept_id = 45 where dept_id = 10;
SELECT * from deptcascade;
SELECT * FROM empcascade;
rollback;
