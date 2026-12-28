CREATE DATABASE IF NOT EXISTS ConstraintsTrainingDB;
USE ConstraintsTrainingDB;
SELECT DATABASE() AS active_database;
SHOW TABLES;

CREATE TABLE TrialLab (
 id INT PRIMARY KEY,
 name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;
DESC TrialLab;
SHOW CREATE TABLE TrialLab;

CREATE TABLE PrimaryKeyLab (
 eid INT PRIMARY KEY,
 name VARCHAR(100)
) ENGINE=InnoDB;
INSERT INTO PrimaryKeyLab VALUES (1,'Rahul'),(2,'Priya');
SELECT * FROM PrimaryKeyLab ORDER BY eid;

SELECT * FROM PrimaryKeyLab WHERE eid=1;
UPDATE PrimaryKeyLab SET name='Rahul Kumar' WHERE eid=1;
SELECT * FROM PrimaryKeyLab WHERE eid=1;

