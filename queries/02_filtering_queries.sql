-- =====================================================
-- 02_filtering_queries.sql
-- Employee Management Database
-- Filtering Data
-- =====================================================

----------------------------------------------------------
-- Query 1: Employees earning more than 60000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary > 60000;

----------------------------------------------------------
-- Query 2: Employees earning less than 55000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary < 55000;

----------------------------------------------------------
-- Query 3: Employees earning exactly 50000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary = 50000;

----------------------------------------------------------
-- Query 4: Employees NOT earning 50000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary <> 50000;

----------------------------------------------------------
-- Query 5: Employees hired after 2021-01-01
----------------------------------------------------------

SELECT *
FROM employees
WHERE hire_date > '2021-01-01';

----------------------------------------------------------
-- Query 6: Employees in Department 2
----------------------------------------------------------

SELECT *
FROM employees
WHERE department_id = 2;

----------------------------------------------------------
-- Query 7: Salary between 50000 and 70000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 70000;

----------------------------------------------------------
-- Query 8: Department 1, 2 or 3
----------------------------------------------------------

SELECT *
FROM employees
WHERE department_id IN (1,2,3);

----------------------------------------------------------
-- Query 9: NOT in Department 2
----------------------------------------------------------

SELECT *
FROM employees
WHERE department_id NOT IN (2);

----------------------------------------------------------
-- Query 10: Salary >60000 AND Department 2
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary > 60000
AND department_id = 2;

----------------------------------------------------------
-- Query 11: Salary >70000 OR Department 1
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary > 70000
OR department_id = 1;

----------------------------------------------------------
-- Query 12: Employees whose first name starts with 'R'
----------------------------------------------------------

SELECT *
FROM employees
WHERE first_name LIKE 'R%';

----------------------------------------------------------
-- Query 13: Employees whose last name ends with 'a'
----------------------------------------------------------

SELECT *
FROM employees
WHERE last_name LIKE '%a';

----------------------------------------------------------
-- Query 14: Employees containing 'ee'
----------------------------------------------------------

SELECT *
FROM employees
WHERE first_name LIKE '%ee%';

----------------------------------------------------------
-- Query 15: Case-insensitive search
----------------------------------------------------------

SELECT *
FROM employees
WHERE first_name ILIKE 'rahul';

----------------------------------------------------------
-- Query 16: Phone number is NULL
----------------------------------------------------------

SELECT *
FROM employees
WHERE phone_number IS NULL;

----------------------------------------------------------
-- Query 17: Phone number is NOT NULL
----------------------------------------------------------

SELECT *
FROM employees
WHERE phone_number IS NOT NULL;

----------------------------------------------------------
-- Query 18: Salary >=50000 AND <=70000
----------------------------------------------------------

SELECT *
FROM employees
WHERE salary >=50000
AND salary<=70000;

----------------------------------------------------------
-- Query 19: Employees NOT hired in 2023
----------------------------------------------------------

SELECT *
FROM employees
WHERE hire_date < '2023-01-01';

----------------------------------------------------------
-- Query 20: Employees hired during 2022
----------------------------------------------------------

SELECT *
FROM employees
WHERE hire_date BETWEEN '2022-01-01'
AND '2022-12-31';