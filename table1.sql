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

INSERT INTO Employees (
    firstname,
    lastname,
    email,
    phone,
    bio,
    job_title,
    salary,
    hire_date,
    department_id,
    manager_id
)
VALUES
(
    'Rahul',
    'Sharma',
    'rahul@company.com',
    '9876543210',
    'HR department manager',
    'HR Manager',
    75000,
    '2022-01-15',
    1,
    NULL
),
(
    'Amit',
    'Verma',
    'amit@company.com',
    '9876543211',
    'Sales department manager',
    'Sales Manager',
    85000,
    '2021-06-10',
    2,
    NULL
),
(
    'Priya',
    'Singh',
    'priya@company.com',
    '9876543212',
    'Technical department manager',
    'Technical Manager',
    100000,
    '2020-03-20',
    3,
    NULL
);