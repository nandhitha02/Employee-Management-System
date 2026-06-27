-- ===========================================================
-- 03_functions.sql
-- Employee Management Database
-- PostgreSQL Functions
-- ===========================================================

----------------------------------------------------------
-- Drop Functions if they already exist
----------------------------------------------------------

DROP FUNCTION IF EXISTS get_department_employee_count(INT);

DROP FUNCTION IF EXISTS get_department_total_salary(INT);

DROP FUNCTION IF EXISTS get_employee_full_name(INT);

DROP FUNCTION IF EXISTS get_average_salary();

DROP FUNCTION IF EXISTS get_project_employee_count(INT);


----------------------------------------------------------
-- Function 1 : Employee Count in a Department
----------------------------------------------------------

CREATE OR REPLACE FUNCTION get_department_employee_count
(
    dept_id INT
)

RETURNS INT

LANGUAGE plpgsql

AS
$$

DECLARE

employee_count INT;

BEGIN

SELECT COUNT(*)

INTO employee_count

FROM employees

WHERE department_id = dept_id;

RETURN employee_count;

END;

$$;


----------------------------------------------------------
-- Function 2 : Total Salary of a Department
----------------------------------------------------------

CREATE OR REPLACE FUNCTION get_department_total_salary
(
    dept_id INT
)

RETURNS DECIMAL

LANGUAGE plpgsql

AS
$$

DECLARE

total_salary DECIMAL;

BEGIN

SELECT SUM(salary)

INTO total_salary

FROM employees

WHERE department_id = dept_id;

RETURN total_salary;

END;

$$;


----------------------------------------------------------
-- Function 3 : Employee Full Name
----------------------------------------------------------

CREATE OR REPLACE FUNCTION get_employee_full_name
(
    emp_id INT
)

RETURNS VARCHAR

LANGUAGE plpgsql

AS
$$

DECLARE

full_name VARCHAR;

BEGIN

SELECT first_name || ' ' || last_name

INTO full_name

FROM employees

WHERE employee_id = emp_id;

RETURN full_name;

END;

$$;


----------------------------------------------------------
-- Function 4 : Average Salary
----------------------------------------------------------

CREATE OR REPLACE FUNCTION get_average_salary()

RETURNS DECIMAL

LANGUAGE plpgsql

AS
$$

DECLARE

avg_salary DECIMAL;

BEGIN

SELECT AVG(salary)

INTO avg_salary

FROM employees;

RETURN avg_salary;

END;

$$;


----------------------------------------------------------
-- Function 5 : Employee Count in a Project
----------------------------------------------------------

CREATE OR REPLACE FUNCTION get_project_employee_count
(
    proj_id INT
)

RETURNS INT

LANGUAGE plpgsql

AS
$$

DECLARE

employee_count INT;

BEGIN

SELECT COUNT(*)

INTO employee_count

FROM employee_projects

WHERE project_id = proj_id;

RETURN employee_count;

END;

$$;