CREATE USER 'tester'@'localhost' IDENTIFIED BY 'AhamBram@123';
GRANT SELECT, INSERT, UPDATE, DELETE ON yourdb.* TO 'tester'@'localhost';
FLUSH PRIVILEGES;