
CREATE DATABASE Employee;


USE Employee;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE Location (
    Location_id INT PRIMARY KEY,
    Location_name VARCHAR(100)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    CONSTRAINT fk_emp_department
       FOREIGN KEY  (department_id)
        REFERENCES departments(department_id),

    CONSTRAINT fk_emp_location
        FOREIGN KEY (location_id)
        REFERENCES location(location_id)
);
ALTER TABLE employees
ADD COLUMN email VARCHAR(255);
ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(255);
ALTER TABLE employees
DROP COLUMN age;
ALTER TABLE employees
CHANGE COLUMN hire_date date_of_joining DATE;


USE Employee;

-- Rename Departments to Departments_Info
RENAME TABLE departments TO departments_info;

-- Rename Location to Locations
RENAME TABLE location TO locations;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE employees;
SET FOREIGN_KEY_CHECKS = 1;
USE Employee;

	-- 1. Drop the Employees table
	DROP TABLE employees;

-- 2. Drop the Employee database
-- First, make sure you're not using the database you're about to drop
USE mysql;  -- or any other database

DROP DATABASE Employee;



