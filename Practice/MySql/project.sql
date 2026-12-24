CREATE TABLE projects (
 project_id INT PRIMARY KEY,
 project_name VARCHAR(50) NOT NULL,
 dept_id INT NOT NULL,
 FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
CREATE TABLE shifts (
 shift_id INT PRIMARY KEY,
 shift_name VARCHAR(50) NOT NULL
);

