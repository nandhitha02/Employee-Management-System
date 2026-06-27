-- =====================================================
-- 04_join_queries.sql
-- Employee Management Database
-- JOIN Queries
-- =====================================================

----------------------------------------------------------
-- Query 1: Employee with Department Name
----------------------------------------------------------

SELECT
e.employee_id,
e.first_name,
e.last_name,
d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

----------------------------------------------------------
-- Query 2: Employee with Department Location
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
d.department_name,
d.location
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

----------------------------------------------------------
-- Query 3: Employees with their Projects
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
p.project_name
FROM employees e
INNER JOIN employee_projects ep
ON e.employee_id = ep.employee_id
INNER JOIN projects p
ON ep.project_id = p.project_id;

----------------------------------------------------------
-- Query 4: Employee + Department + Project
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
d.department_name,
p.project_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN employee_projects ep
ON e.employee_id = ep.employee_id
INNER JOIN projects p
ON ep.project_id = p.project_id;

----------------------------------------------------------
-- Query 5: LEFT JOIN
Show all employees even if they have no project
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
p.project_name
FROM employees e
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
LEFT JOIN projects p
ON ep.project_id = p.project_id;

----------------------------------------------------------
-- Query 6: RIGHT JOIN
Show all projects even if no employee is assigned
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
p.project_name
FROM employees e
RIGHT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
RIGHT JOIN projects p
ON ep.project_id = p.project_id;

----------------------------------------------------------
-- Query 7: Employees without Projects
----------------------------------------------------------

SELECT
e.first_name,
e.last_name
FROM employees e
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
WHERE ep.project_id IS NULL;

----------------------------------------------------------
-- Query 8: Project Count for Each Employee
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
COUNT(ep.project_id) AS total_projects
FROM employees e
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
GROUP BY
e.employee_id,
e.first_name,
e.last_name;

----------------------------------------------------------
-- Query 9: Employee Count for Each Project
----------------------------------------------------------

SELECT
p.project_name,
COUNT(ep.employee_id) AS total_employees
FROM projects p
LEFT JOIN employee_projects ep
ON p.project_id = ep.project_id
GROUP BY
p.project_id,
p.project_name;

----------------------------------------------------------
-- Query 10: Employees working in Hyderabad
----------------------------------------------------------

SELECT
e.first_name,
e.last_name,
d.location
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.location = 'Hyderabad';

----------------------------------------------------------
-- Query 11: Highest Paid Employee in Each Department
----------------------------------------------------------

SELECT
d.department_name,
MAX(e.salary) AS highest_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

----------------------------------------------------------
-- Query 12: Total Salary by Department
----------------------------------------------------------

SELECT
d.department_name,
SUM(e.salary) AS total_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

----------------------------------------------------------
-- Query 13: Average Salary by Department
----------------------------------------------------------

SELECT
d.department_name,
ROUND(AVG(e.salary),2) AS average_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

----------------------------------------------------------
-- Query 14: Department with Highest Salary Cost
----------------------------------------------------------

SELECT
d.department_name,
SUM(e.salary) AS total_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_salary DESC
LIMIT 1;

----------------------------------------------------------
-- Query 15: Complete Employee Report
----------------------------------------------------------

SELECT
e.employee_id,
e.first_name,
e.last_name,
d.department_name,
d.location,
e.salary,
p.project_name,
p.status
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
LEFT JOIN projects p
ON ep.project_id = p.project_id
ORDER BY e.employee_id;