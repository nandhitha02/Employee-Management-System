-- ===========================================================
-- 04_triggers.sql
-- Employee Management Database
-- Database Triggers
-- ===========================================================

----------------------------------------------------------
-- Drop Trigger if it already exists
----------------------------------------------------------

DROP TRIGGER IF EXISTS trg_salary_audit
ON employees;


----------------------------------------------------------
-- Drop Trigger Function if it already exists
----------------------------------------------------------

DROP FUNCTION IF EXISTS log_salary_change();


----------------------------------------------------------
-- Trigger Function
----------------------------------------------------------

CREATE OR REPLACE FUNCTION log_salary_change()

RETURNS TRIGGER

LANGUAGE plpgsql

AS
$$

BEGIN

----------------------------------------------------------
-- Insert into salary_history only if salary changes
----------------------------------------------------------

IF OLD.salary <> NEW.salary THEN

INSERT INTO salary_history
(
employee_id,
old_salary,
new_salary,
changed_on
)

VALUES
(
OLD.employee_id,
OLD.salary,
NEW.salary,
CURRENT_DATE
);

END IF;

RETURN NEW;

END;

$$;


----------------------------------------------------------
-- Create Trigger
----------------------------------------------------------

CREATE TRIGGER trg_salary_audit

AFTER UPDATE OF salary

ON employees

FOR EACH ROW

EXECUTE FUNCTION log_salary_change();