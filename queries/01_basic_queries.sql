-- =====================================================
-- 01_basic_queries.sql
-- Employee Management Database
-- Basic SQL Queries
-- =====================================================

----------------------------------------------------------
-- Query 1: Display all employees
----------------------------------------------------------

SELECT *
FROM employees;

----------------------------------------------------------
-- Query 2: Display selected columns
----------------------------------------------------------

SELECT
employee_id,
first_name,
last_name,
salary
FROM employees;

----------------------------------------------------------
-- Query 3: Display all departments
----------------------------------------------------------

SELECT *
FROM departments;

----------------------------------------------------------
-- Query 4: Display all projects
----------------------------------------------------------

SELECT *
FROM projects;

----------------------------------------------------------
-- Query 5: Display employee names only
----------------------------------------------------------

SELECT
first_name,
last_name
FROM employees;

----------------------------------------------------------
-- Query 6: Show employee full names
----------------------------------------------------------

SELECT
first_name || ' ' || last_name AS full_name
FROM employees;

----------------------------------------------------------
-- Query 7: Display unique department IDs
----------------------------------------------------------

SELECT DISTINCT department_id
FROM employees;

----------------------------------------------------------
-- Query 8: Display employees ordered by salary
----------------------------------------------------------

SELECT *
FROM employees
ORDER BY salary;

----------------------------------------------------------
-- Query 9: Display employees ordered by highest salary
----------------------------------------------------------

SELECT *
FROM employees
ORDER BY salary DESC;

----------------------------------------------------------
-- Query 10: Display first five employees
----------------------------------------------------------

SELECT *
FROM employees
LIMIT 5;