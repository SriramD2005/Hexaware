
-- INSERT INTO UniqueLab VALUES
-- (1,'E001','rahul@lab.test'),(2,'E002','priya@lab.test');

SELECT * from uniqueLab;
drop table notnulllab;
CREATE TABLE NotNullLab (
 id INT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 salary DECIMAL(10,2) NOT NULL,
 phone VARCHAR(20) NULL,
 CONSTRAINT UNIQUE unique_name (name)
) ENGINE=InnoDB;
INSERT INTO NotNullLab VALUES (1,'Rahul',35000,NULL);


-- INSERT INTO NotNullLab VALUES (2,NULL,40000,'9876500000');
-- INSERT INTO NotNullLab (id,name) VALUES (3,'Priya');
-- INSERT INTO NotNullLab VALUES (4,'',0,NULL);

