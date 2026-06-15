CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           name VARCHAR(50),
                           position VARCHAR(50)
);

CREATE TABLE employee_log (
                              log_id SERIAL PRIMARY KEY,
                              emp_name VARCHAR(50),
                              action_time TIMESTAMP
);

INSERT INTO employees (name, position) VALUES ('Alice', 'Manager');
INSERT INTO employees (name, position) VALUES ('Bob', 'Developer');

INSERT INTO employee_log (emp_name, action_time) VALUES ('Alice', NOW());
INSERT INTO employee_log (emp_name, action_time) VALUES ('Bob', NOW());


CREATE OR REPLACE FUNCTION update_employee() RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO employee_log (emp_name, action_time) VALUES (NEW.name, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER employee_update_trigger
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION update_employee();


UPDATE employees SET position = 'Senior Developer' WHERE name = 'Bob';

SELECT * FROM employees;
SELECT * FROM employee_log;