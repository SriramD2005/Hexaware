-- drop table checklab;
CREATE TABLE CheckLab (
 eid INT PRIMARY KEY,
 age INT NOT NULL CHECK (age BETWEEN 18 AND 65),
 salary DECIMAL(10,2) NOT NULL,
 CHECK (salary >= 25000) 
) ENGINE=InnoDB;
INSERT INTO CheckLab VALUES (1,25,35000);


desc checklab;
-- 