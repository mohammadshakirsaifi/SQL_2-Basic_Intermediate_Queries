/* =========================================================
   SQL_2: Basic & Intermediate SQL Queries
   Student Name: Mohammad Shakir
   Database: company_db
   ========================================================= */

/* =========================================================
   1. DATABASE SELECTION
   ========================================================= */
USE company_db;

/* =========================================================
   2. TABLE CREATION
   ========================================================= */

/* Companies table */
CREATE TABLE IF NOT EXISTS companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL
);

/* Departments table */
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    company_id INT,
    CONSTRAINT fk_company
        FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);

/* Employees table */
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    department_id INT,
    salary DECIMAL(15,2) NOT NULL,
    hire_date DATE NOT NULL,
    manager_id INT,
    job_title VARCHAR(255) NOT NULL,
    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

/* =========================================================
   3. DATA INSERTION
   ========================================================= */

/* Insert companies */
INSERT INTO companies (company_id, company_name) VALUES
(1, 'TechNova Solutions'),
(2, 'GlobalSoft Pvt Ltd');

/* Insert departments */
INSERT INTO departments (department_id, department_name, company_id) VALUES
(101, 'Human Resources', 1),
(102, 'Engineering', 1),
(103, 'HR', 1),
(104, 'Admin', 1),
(201, 'Sales', 2),
(202, 'Marketing', 2),
(203, 'IT', 2),
(204, 'Finance', 2);

/* Insert employees */
INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    department_id,
    salary,
    hire_date,
    manager_id,
    job_title
) VALUES
(1, 'John', 'Doe', 102, 75000.00, '2022-03-15', NULL, 'Senior Engineer'),
(2, 'Jane', 'Smith', 102, 65000.00, '2023-01-10', 1, 'Software Engineer'),
(3, 'Rahul', 'Verma', 101, 50000.00, '2021-06-01', NULL, 'HR Manager'),
(4, 'Anita', 'Sharma', 201, 55000.00, '2022-09-20', NULL, 'Sales Executive'),
(5, 'Amit', 'Patel', 202, 60000.00, '2023-02-05', NULL, 'Marketing Analyst');

/* =========================================================
   4. VIEW EXISTING DATA (Screenshots 2–7)
   ========================================================= */
SELECT * FROM companies;
SELECT * FROM departments;
SELECT * FROM employees;

/* =========================================================
   QUERY (a): Retrieve all employees
   Screenshot: 08-query-all-employees.png
   ========================================================= */
SELECT *
FROM employees;

/* =========================================================
   QUERY (b): Employees working in the 'Sales' department
   Screenshot: 09-query-sales-department.png
   ========================================================= */
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.job_title,
    e.salary,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'Sales';

/* =========================================================
   QUERY (c): List unique job titles
   Screenshot: 10-query-unique-job-titles.png
   ========================================================= */
SELECT DISTINCT job_title
FROM employees;

/* =========================================================
   QUERY (d): Sort employees by salary (descending)
   Screenshot: 11-query-salary-desc.png
   ========================================================= */
SELECT
    employee_id,
    first_name,
    last_name,
    job_title,
    salary
FROM employees
ORDER BY salary DESC;

/* =========================================================
   QUERY (e): Count total number of employees
   Screenshot: 12-query-total-employees.png
   ========================================================= */
SELECT COUNT(*) AS total_employees
FROM employees;

/* =========================================================
   QUERY (f): Average salary per department
   Screenshot: 13-query-average-salary-department.png
   ========================================================= */
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name;

/* =========================================================
   QUERY (g): Employee name with department
   Screenshot: 14-query-employee-department-join.png
   ========================================================= */
SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id;
