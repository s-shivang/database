CREATE TABLE Employees (
    employee_id SERIAL PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK(salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (
        employee_status IN ('active', 'on_leave', 'inactive', 'terminated')),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT  REFERENCES departments(department_id),
    manager_id INT REFERENCES Employees(employee_id)    
);

