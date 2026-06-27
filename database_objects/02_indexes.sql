-- ===========================================================
-- 02_indexes.sql
-- Employee Management Database
-- Database Indexes
-- ===========================================================

----------------------------------------------------------
-- Drop indexes if they already exist
----------------------------------------------------------

DROP INDEX IF EXISTS idx_employee_email;
DROP INDEX IF EXISTS idx_employee_department;
DROP INDEX IF EXISTS idx_employee_salary;
DROP INDEX IF EXISTS idx_project_status;
DROP INDEX IF EXISTS idx_salary_history_employee;

----------------------------------------------------------
-- Index 1 : Employee Email
----------------------------------------------------------

CREATE INDEX idx_employee_email

ON employees(email);

----------------------------------------------------------
-- Index 2 : Department ID
----------------------------------------------------------

CREATE INDEX idx_employee_department

ON employees(department_id);

----------------------------------------------------------
-- Index 3 : Salary
----------------------------------------------------------

CREATE INDEX idx_employee_salary

ON employees(salary);

----------------------------------------------------------
-- Index 4 : Project Status
----------------------------------------------------------

CREATE INDEX idx_project_status

ON projects(status);

----------------------------------------------------------
-- Index 5 : Salary History Employee
----------------------------------------------------------

CREATE INDEX idx_salary_history_employee

ON salary_history(employee_id);