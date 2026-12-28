ALTER TABLE emp_schema ADD phone VARCHAR(15);
ALTER TABLE emp_schema MODIFY phone VARCHAR(20);
ALTER TABLE emp_schema RENAME COLUMN phone TO mobile;
DESCRIBE emp_schema;