-- schema.sql
-- Create database and tables for Employee Attrition Analysis (works in MySQL / MariaDB)

CREATE DATABASE IF NOT EXISTS employee_attrition_analysis;
USE employee_attrition_analysis;

-- Department Table
CREATE TABLE IF NOT EXISTS department (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL
);

-- Employee Table
CREATE TABLE IF NOT EXISTS employee (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  department_id INT,
  job_role VARCHAR(100),
  education_level VARCHAR(50),
  salary INT,
  years_at_company INT,
  monthly_hours INT,
  satisfaction_level DECIMAL(3,2),
  attrition VARCHAR(5),  -- 'Yes' or 'No'
  FOREIGN KEY (department_id) REFERENCES department(department_id)
);
