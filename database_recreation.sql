-- 1. Database Recreation
-- Drop the 'employee' database if it exists
DROP DATABASE IF EXISTS employee;

-- Recreate it
CREATE DATABASE employee;
USE employee;
-- 2. Locations Table (create before departments/employees because of FKs)
-- - Auto-increment unique identifier
-- - No NULLs, no duplicates on location_id and location_name
CREATE TABLE locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100) NOT NULL,
    UNIQUE (location_name)
);
-- 3. Departments Table
-- - department_id uniquely identifies each department
-- - department_name: NOT NULL and no duplicates
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    UNIQUE (department_name)
);
-- 4. Employees Table
-- - employee_id: distinct identifier (PK)
-- - employee_name: NOT NULL
-- - gender: only 'M' or 'F'
-- - age: >= 18
-- - hire_date: default to CURRENT_DATE if not specified
-- - department_id: FK to departments(department_id)
-- - location_id: FK to locations(location_id)
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    age INT,
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(255),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,

    -- Constraints
    CONSTRAINT chk_emp_gender
        CHECK (gender IN ('M', 'F')),

    CONSTRAINT chk_emp_age
        CHECK (age >= 18),

    -- Foreign keys establishing links
    CONSTRAINT fk_emp_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    CONSTRAINT fk_emp_location
        FOREIGN KEY (location_id)
        REFERENCES locations(location_id)
);




