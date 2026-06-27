-- ===========================================================
-- 05_transactions.sql
-- Employee Management Database
-- Database Transactions
-- ===========================================================

----------------------------------------------------------
-- Transaction 1 : Commit Example
----------------------------------------------------------

BEGIN;

UPDATE employees

SET salary = salary + 5000

WHERE employee_id = 2;

COMMIT;


----------------------------------------------------------
-- Verify Salary Update
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary

FROM employees

WHERE employee_id = 2;


----------------------------------------------------------
-- Transaction 2 : Rollback Example
----------------------------------------------------------

BEGIN;

UPDATE employees

SET salary = salary + 10000

WHERE employee_id = 3;

ROLLBACK;


----------------------------------------------------------
-- Verify Rollback
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary

FROM employees

WHERE employee_id = 3;


----------------------------------------------------------
-- Transaction 3 : Multiple Updates
----------------------------------------------------------

BEGIN;

UPDATE employees

SET salary = salary + 2000

WHERE employee_id = 4;

UPDATE employees

SET salary = salary + 3000

WHERE employee_id = 5;

COMMIT;


----------------------------------------------------------
-- Verify Multiple Updates
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary

FROM employees

WHERE employee_id IN (4,5);


----------------------------------------------------------
-- Transaction 4 : Savepoint Example
----------------------------------------------------------

BEGIN;

UPDATE employees

SET salary = salary + 1000

WHERE employee_id = 6;

SAVEPOINT first_update;

UPDATE employees

SET salary = salary + 2000

WHERE employee_id = 7;

ROLLBACK TO SAVEPOINT first_update;

COMMIT;


----------------------------------------------------------
-- Verify Savepoint
----------------------------------------------------------

SELECT
employee_id,
first_name,
salary

FROM employees

WHERE employee_id IN (6,7);


----------------------------------------------------------
-- Transaction 5 : Transfer Salary Budget
----------------------------------------------------------

BEGIN;

UPDATE departments

SET location = 'Bangalore HQ'

WHERE department_id = 1;

UPDATE departments

SET location = 'Hyderabad HQ'

WHERE department_id = 2;

COMMIT;


----------------------------------------------------------
-- Verify Department Changes
----------------------------------------------------------

SELECT *

FROM departments

WHERE department_id IN (1,2);