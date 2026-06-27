-- =====================================================
-- 03_aggregate_queries.sql
-- Aggregate Functions
-- =====================================================

----------------------------------------------------------
-- Query 1: Total number of employees
----------------------------------------------------------

SELECT COUNT(*) AS total_employees
FROM employees;

----------------------------------------------------------
-- Query 2: Total departments
----------------------------------------------------------

SELECT COUNT(*) AS total_departments
FROM departments;

----------------------------------------------------------
-- Query 3: Average salary
----------------------------------------------------------

SELECT AVG(salary) AS average_salary
FROM employees;

----------------------------------------------------------
-- Query 4: Highest salary
----------------------------------------------------------

SELECT MAX(salary) AS highest_salary
FROM employees;

----------------------------------------------------------
-- Query 5: Lowest salary
----------------------------------------------------------

SELECT MIN(salary) AS lowest_salary
FROM employees;

----------------------------------------------------------
-- Query 6: Total salary paid
----------------------------------------------------------

SELECT SUM(salary) AS total_salary
FROM employees;

----------------------------------------------------------
-- Query 7: Employee count by department
----------------------------------------------------------

SELECT
department_id,
COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 8: Average salary by department
----------------------------------------------------------

SELECT
department_id,
ROUND(AVG(salary),2) AS average_salary
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 9: Highest salary in each department
----------------------------------------------------------

SELECT
department_id,
MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 10: Lowest salary in each department
----------------------------------------------------------

SELECT
department_id,
MIN(salary) AS lowest_salary
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 11: Departments having more than one employee
----------------------------------------------------------

SELECT
department_id,
COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;

----------------------------------------------------------
-- Query 12: Departments with average salary above 60000
----------------------------------------------------------

SELECT
department_id,
ROUND(AVG(salary),2) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 60000;

----------------------------------------------------------
-- Query 13: Department-wise total salary
----------------------------------------------------------

SELECT
department_id,
SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 14: Department-wise maximum and minimum salary
----------------------------------------------------------

SELECT
department_id,
MAX(salary) AS max_salary,
MIN(salary) AS min_salary
FROM employees
GROUP BY department_id;

----------------------------------------------------------
-- Query 15: Number of projects
----------------------------------------------------------

SELECT COUNT(*) AS total_projects
FROM projects;