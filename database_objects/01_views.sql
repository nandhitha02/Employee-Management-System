-- ===========================================================
-- 01_views.sql
-- Employee Management Database
-- Database Views
-- ===========================================================

----------------------------------------------------------
-- View 1 : Employee Summary
----------------------------------------------------------

CREATE OR REPLACE VIEW employee_summary AS

SELECT

e.employee_id,
e.first_name,
e.last_name,
e.email,
d.department_name,
d.location,
e.salary

FROM employees e

JOIN departments d

ON e.department_id=d.department_id;


----------------------------------------------------------
-- View 2 : Employee Project Details
----------------------------------------------------------

CREATE OR REPLACE VIEW employee_project_details AS

SELECT

e.employee_id,
e.first_name,
e.last_name,
p.project_name,
p.status

FROM employees e

JOIN employee_projects ep

ON e.employee_id=ep.employee_id

JOIN projects p

ON ep.project_id=p.project_id;


----------------------------------------------------------
-- View 3 : Department Salary Summary
----------------------------------------------------------

CREATE OR REPLACE VIEW department_salary_summary AS

SELECT

d.department_name,

COUNT(e.employee_id) AS total_employees,

SUM(e.salary) AS total_salary,

ROUND(AVG(e.salary),2) AS average_salary,

MAX(e.salary) AS highest_salary,

MIN(e.salary) AS lowest_salary

FROM departments d

LEFT JOIN employees e

ON d.department_id=e.department_id

GROUP BY d.department_name;


----------------------------------------------------------
-- View 4 : Active Projects
----------------------------------------------------------

CREATE OR REPLACE VIEW active_projects AS

SELECT *

FROM projects

WHERE status='Active';


----------------------------------------------------------
-- View 5 : Employee Salary History
----------------------------------------------------------

CREATE OR REPLACE VIEW employee_salary_history AS

SELECT

e.employee_id,

e.first_name,

sh.old_salary,

sh.new_salary,

sh.changed_on

FROM employees e

JOIN salary_history sh

ON e.employee_id=sh.employee_id;