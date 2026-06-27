-- ===========================================================
-- 06_window_functions.sql
-- Employee Management Database
-- Window Functions
-- ===========================================================


----------------------------------------------------------
-- Query 1 : Assign Row Number to Employees
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

ROW_NUMBER() OVER
(
ORDER BY salary DESC
) AS row_number

FROM employees;


----------------------------------------------------------
-- Query 2 : Rank Employees by Salary
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

RANK() OVER
(
ORDER BY salary DESC
) AS salary_rank

FROM employees;


----------------------------------------------------------
-- Query 3 : Dense Rank Employees
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

DENSE_RANK() OVER
(
ORDER BY salary DESC
) AS dense_rank

FROM employees;


----------------------------------------------------------
-- Query 4 : Rank Employees Department Wise
----------------------------------------------------------

SELECT
employee_id,
first_name,
department_id,
salary,

RANK() OVER
(
PARTITION BY department_id
ORDER BY salary DESC
) AS department_rank

FROM employees;


----------------------------------------------------------
-- Query 5 : Row Number Department Wise
----------------------------------------------------------

SELECT
employee_id,
first_name,
department_id,

ROW_NUMBER() OVER
(
PARTITION BY department_id
ORDER BY employee_id
) AS row_number

FROM employees;


----------------------------------------------------------
-- Query 6 : Previous Salary using LAG()
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

LAG(salary)
OVER
(
ORDER BY salary
) AS previous_salary

FROM employees;


----------------------------------------------------------
-- Query 7 : Next Salary using LEAD()
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

LEAD(salary)
OVER
(
ORDER BY salary
) AS next_salary

FROM employees;


----------------------------------------------------------
-- Query 8 : Salary Difference
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

salary -
LAG(salary)
OVER
(
ORDER BY salary
) AS salary_difference

FROM employees;


----------------------------------------------------------
-- Query 9 : Running Total Salary
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

SUM(salary)
OVER
(
ORDER BY employee_id
) AS running_total

FROM employees;


----------------------------------------------------------
-- Query 10 : Running Average Salary
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary,

AVG(salary)
OVER
(
ORDER BY employee_id
) AS running_average

FROM employees;


----------------------------------------------------------
-- Query 11 : Highest Paid Employee Per Department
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
) AS rn

FROM employees

) x

WHERE rn = 1;


----------------------------------------------------------
-- Query 12 : Lowest Paid Employee Per Department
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
ORDER BY salary ASC
) AS rn

FROM employees

) x

WHERE rn = 1;


----------------------------------------------------------
-- Query 13 : Top 2 Highest Paid Employees
----------------------------------------------------------

SELECT *

FROM
(
SELECT

employee_id,
first_name,
salary,

DENSE_RANK()
OVER
(
ORDER BY salary DESC
) AS salary_rank

FROM employees

) x

WHERE salary_rank <=2;


----------------------------------------------------------
-- Query 14 : Cumulative Salary By Department
----------------------------------------------------------

SELECT

employee_id,
department_id,
salary,

SUM(salary)
OVER
(
PARTITION BY department_id
ORDER BY employee_id
) AS cumulative_salary

FROM employees;


----------------------------------------------------------
-- Query 15 : Employee Count Per Department
----------------------------------------------------------

SELECT

employee_id,
first_name,
department_id,

COUNT(*)
OVER
(
PARTITION BY department_id
) AS employees_in_department

FROM employees;