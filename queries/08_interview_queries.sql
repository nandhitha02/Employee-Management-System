-- ===========================================================
-- 08_interview_queries.sql
-- Employee Management Database
-- Frequently Asked SQL Interview Questions
-- ===========================================================

----------------------------------------------------------
-- Query 1 : Display all employees
----------------------------------------------------------

SELECT *
FROM employees;


----------------------------------------------------------
-- Query 2 : Highest Salary
----------------------------------------------------------

SELECT
MAX(salary)
FROM employees;


----------------------------------------------------------
-- Query 3 : Second Highest Salary
----------------------------------------------------------

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
OFFSET 1 LIMIT 1;


----------------------------------------------------------
-- Query 4 : Third Highest Salary
----------------------------------------------------------

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
OFFSET 2 LIMIT 1;


----------------------------------------------------------
-- Query 5 : Employee having Highest Salary
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary =
(
SELECT MAX(salary)
FROM employees
);


----------------------------------------------------------
-- Query 6 : Lowest Salary
----------------------------------------------------------

SELECT *
FROM employees
ORDER BY salary
LIMIT 1;


----------------------------------------------------------
-- Query 7 : Top 5 Highest Paid Employees
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary
FROM employees
ORDER BY salary DESC
LIMIT 5;


----------------------------------------------------------
-- Query 8 : Employees earning above Average Salary
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
(
SELECT AVG(salary)
FROM employees
);


----------------------------------------------------------
-- Query 9 : Employee Count
----------------------------------------------------------

SELECT COUNT(*)
FROM employees;


----------------------------------------------------------
-- Query 10 : Department Wise Employee Count
----------------------------------------------------------

SELECT
department_id,
COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;


----------------------------------------------------------
-- Query 11 : Department Wise Average Salary
----------------------------------------------------------

SELECT
department_id,
ROUND(AVG(salary),2)
FROM employees
GROUP BY department_id;


----------------------------------------------------------
-- Query 12 : Employees hired after 2022
----------------------------------------------------------

SELECT *
FROM employees
WHERE hire_date > '2022-01-01';


----------------------------------------------------------
-- Query 13 : Highest Paid Employee in each Department
----------------------------------------------------------

SELECT *

FROM
(
SELECT
employee_id,
first_name,
department_id,
salary,

ROW_NUMBER() OVER
(
PARTITION BY department_id
ORDER BY salary DESC
)
AS rn

FROM employees
)t

WHERE rn=1;


----------------------------------------------------------
-- Query 14 : Rank Employees
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

RANK() OVER
(
ORDER BY salary DESC
)
AS salary_rank

FROM employees;


----------------------------------------------------------
-- Query 15 : Dense Rank Employees
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

DENSE_RANK() OVER
(
ORDER BY salary DESC
)
AS salary_rank

FROM employees;


----------------------------------------------------------
-- Query 16 : Employees without Projects
----------------------------------------------------------

SELECT
e.employee_id,
e.first_name

FROM employees e

LEFT JOIN employee_projects ep

ON e.employee_id=ep.employee_id

WHERE ep.project_id IS NULL;


----------------------------------------------------------
-- Query 17 : Number of Employees in each Project
----------------------------------------------------------

SELECT
project_id,
COUNT(employee_id)

FROM employee_projects

GROUP BY project_id;


----------------------------------------------------------
-- Query 18 : Employee Salary with Department Name
----------------------------------------------------------

SELECT

e.first_name,

d.department_name,

e.salary

FROM employees e

JOIN departments d

ON e.department_id=d.department_id;


----------------------------------------------------------
-- Query 19 : Employees earning between 50K and 70K
----------------------------------------------------------

SELECT *

FROM employees

WHERE salary BETWEEN 50000 AND 70000;


----------------------------------------------------------
-- Query 20 : Employees ordered by Salary
----------------------------------------------------------

SELECT *

FROM employees

ORDER BY salary DESC;


----------------------------------------------------------
-- Query 21 : Running Total Salary
----------------------------------------------------------

SELECT

employee_id,

first_name,

salary,

SUM(salary)

OVER
(
ORDER BY employee_id
)

AS running_total

FROM employees;


----------------------------------------------------------
-- Query 22 : Previous Employee Salary
----------------------------------------------------------

SELECT

employee_id,

first_name,

salary,

LAG(salary)

OVER
(
ORDER BY employee_id
)

AS previous_salary

FROM employees;


----------------------------------------------------------
-- Query 23 : Next Employee Salary
----------------------------------------------------------

SELECT

employee_id,

first_name,

salary,

LEAD(salary)

OVER
(
ORDER BY employee_id
)

AS next_salary

FROM employees;


----------------------------------------------------------
-- Query 24 : Employees hired first
----------------------------------------------------------

SELECT *

FROM employees

ORDER BY hire_date

LIMIT 5;


----------------------------------------------------------
-- Query 25 : Complete Employee Report
----------------------------------------------------------

SELECT

e.employee_id,

e.first_name,

e.last_name,

d.department_name,

e.salary,

p.project_name

FROM employees e

LEFT JOIN departments d

ON e.department_id=d.department_id

LEFT JOIN employee_projects ep

ON e.employee_id=ep.employee_id

LEFT JOIN projects p

ON ep.project_id=p.project_id

ORDER BY salary DESC;