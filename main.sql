CREATE TABLE departments(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments(department_name)
VALUES ('HR'), ('Sales'), ('Technical');

INSERT INTO departments(department_id, department_name)
VALUES (10, 'Service');


SELECT * FROM departments;