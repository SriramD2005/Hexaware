drop table autoidlab;
CREATE TABLE AutoIdLab (
 eid INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;
INSERT INTO AutoIdLab(name) VALUES ('Rahul'),('Priya'); -- in multi row insert the last_insert_id return first primary key 
INSERT INTO AutoIdLab(name) VALUES ('sridhar'); 
SELECT * FROM AutoIdLab ORDER BY eid;
select LAST_INSERT_ID() as lastly_inserted_primary_key;
delete from autoidlab where eid = 3;
INSERT INTO AutoIdLab(name) VALUES ('Sneha');
SELECT * FROM AutoIdLab ORDER BY eid;