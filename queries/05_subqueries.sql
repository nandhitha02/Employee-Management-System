-- =====================================================
-- 05_subqueries.sql
-- Employee Management Database
-- Subqueries
-- =====================================================

----------------------------------------------------------
-- Query 1: Employee(s) with Highest Salary
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary =
(
    SELECT MAX(salary)
    FROM employees
);

----------------------------------------------------------
-- Query 2: Employees earning above Average Salary
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

----------------------------------------------------------
-- Query 3: Employees working in the IT Department
----------------------------------------------------------

SELECT *
FROM employees
WHERE department_id =
(
    SELECT department_id
    FROM departments
    WHERE department_name = 'IT'
);

----------------------------------------------------------
-- Query 4: Employees working in departments located in Hyderabad
----------------------------------------------------------

SELECT *
FROM employees
WHERE department_id IN
(
    SELECT department_id
    FROM departments
    WHERE location = 'Hyderabad'
);

----------------------------------------------------------
-- Query 5: Projects assigned to Rahul
----------------------------------------------------------

SELECT *
FROM projects
WHERE project_id IN
(
    SELECT project_id
    FROM employee_projects
    WHERE employee_id =
    (
        SELECT employee_id
        FROM employees
        WHERE first_name='Rahul'
    )
);

----------------------------------------------------------
-- Query 6: Departments having employees
----------------------------------------------------------

SELECT *
FROM departments
WHERE department_id IN
(
    SELECT DISTINCT department_id
    FROM employees
);

----------------------------------------------------------
-- Query 7: Departments without Employees
----------------------------------------------------------

SELECT *
FROM departments
WHERE department_id NOT IN
(
    SELECT department_id
    FROM employees
);

----------------------------------------------------------
-- Query 8: Employees whose salary is greater than ALL employees in department 4
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
ALL
(
    SELECT salary
    FROM employees
    WHERE department_id = 4
);

----------------------------------------------------------
-- Query 9: Employees earning more than ANY employee in department 3
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
ANY
(
    SELECT salary
    FROM employees
    WHERE department_id = 3
);

----------------------------------------------------------
-- Query 10: EXISTS Example
----------------------------------------------------------

SELECT *
FROM departments d
WHERE EXISTS
(
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

----------------------------------------------------------
-- Query 11: Correlated Subquery
Highest Paid Employee in Every Department
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,
department_id
FROM employees e1
WHERE salary =
(
    SELECT MAX(salary)
    FROM employees e2
    WHERE e2.department_id=e1.department_id
);

----------------------------------------------------------
-- Query 12: Employees whose salary equals department average
----------------------------------------------------------

SELECT *
FROM employees e1
WHERE salary =
(
    SELECT AVG(salary)
    FROM employees e2
    WHERE e1.department_id=e2.department_id
);

----------------------------------------------------------
-- Query 13: Employees hired after Rahul
----------------------------------------------------------

SELECT *
FROM employees
WHERE hire_date >
(
    SELECT hire_date
    FROM employees
    WHERE first_name='Rahul'
);

----------------------------------------------------------
-- Query 14: Departments with Average Salary > 60000
----------------------------------------------------------

SELECT *
FROM departments
WHERE department_id IN
(
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING AVG(salary)>60000
);

----------------------------------------------------------
-- Query 15: Second Highest Salary
----------------------------------------------------------

SELECT MAX(salary)
FROM employees
WHERE salary <
(
    SELECT MAX(salary)
    FROM employees
);