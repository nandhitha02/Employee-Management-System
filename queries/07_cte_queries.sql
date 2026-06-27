-- ===========================================================
-- 07_cte_queries.sql
-- Employee Management Database
-- Common Table Expressions (CTEs)
-- ===========================================================

----------------------------------------------------------
-- Query 1 : Average Salary by Department
----------------------------------------------------------

WITH department_salary AS
(
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)

SELECT *
FROM department_salary;


----------------------------------------------------------
-- Query 2 : Employees earning above Department Average
----------------------------------------------------------

WITH department_salary AS
(
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)

SELECT
    e.employee_id,
    e.first_name,
    e.salary,
    ds.average_salary
FROM employees e
JOIN department_salary ds
ON e.department_id = ds.department_id
WHERE e.salary > ds.average_salary;


----------------------------------------------------------
-- Query 3 : Department-wise Total Salary
----------------------------------------------------------

WITH total_salary AS
(
    SELECT
        department_id,
        SUM(salary) AS total_salary
    FROM employees
    GROUP BY department_id
)

SELECT *
FROM total_salary
ORDER BY total_salary DESC;


----------------------------------------------------------
-- Query 4 : Highest Paid Employee in Every Department
----------------------------------------------------------

WITH ranked_employee AS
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
)

SELECT *
FROM ranked_employee
WHERE rn = 1;


----------------------------------------------------------
-- Query 5 : Lowest Paid Employee in Every Department
----------------------------------------------------------

WITH ranked_employee AS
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
)

SELECT *
FROM ranked_employee
WHERE rn = 1;


----------------------------------------------------------
-- Query 6 : Employees Working on Projects
----------------------------------------------------------

WITH employee_project AS
(
    SELECT
        e.employee_id,
        e.first_name,
        p.project_name

    FROM employees e

    JOIN employee_projects ep
    ON e.employee_id = ep.employee_id

    JOIN projects p
    ON ep.project_id = p.project_id
)

SELECT *
FROM employee_project;


----------------------------------------------------------
-- Query 7 : Employees Without Projects
----------------------------------------------------------

WITH employee_project AS
(
    SELECT
        employee_id
    FROM employee_projects
)

SELECT
    employee_id,
    first_name
FROM employees
WHERE employee_id NOT IN
(
    SELECT employee_id
    FROM employee_project
);


----------------------------------------------------------
-- Query 8 : Department Employee Count
----------------------------------------------------------

WITH department_count AS
(
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employees
    GROUP BY department_id
)

SELECT *
FROM department_count;


----------------------------------------------------------
-- Query 9 : Top 3 Highest Paid Employees
----------------------------------------------------------

WITH ranked_employee AS
(
    SELECT
        employee_id,
        first_name,
        salary,

        DENSE_RANK() OVER
        (
            ORDER BY salary DESC
        ) AS salary_rank

    FROM employees
)

SELECT *
FROM ranked_employee
WHERE salary_rank <= 3;


----------------------------------------------------------
-- Query 10 : Salary Statistics
----------------------------------------------------------

WITH salary_stats AS
(
    SELECT
        AVG(salary) AS average_salary,
        MAX(salary) AS highest_salary,
        MIN(salary) AS lowest_salary,
        SUM(salary) AS total_salary
    FROM employees
)

SELECT *
FROM salary_stats;


----------------------------------------------------------
-- Query 11 : Employees Hired After Average Hire Date
----------------------------------------------------------

WITH average_date AS
(
    SELECT
        AVG(hire_date - DATE '2000-01-01') AS avg_days
    FROM employees
)

SELECT *
FROM employees
WHERE (hire_date - DATE '2000-01-01') >
(
    SELECT avg_days
    FROM average_date
);


----------------------------------------------------------
-- Query 12 : Department Budget Requirement
----------------------------------------------------------

WITH department_budget AS
(
    SELECT
        department_id,
        SUM(salary) * 12 AS yearly_salary_budget
    FROM employees
    GROUP BY department_id
)

SELECT *
FROM department_budget
ORDER BY yearly_salary_budget DESC;


----------------------------------------------------------
-- Query 13 : Project Assignment Count
----------------------------------------------------------

WITH assignment_count AS
(
    SELECT
        project_id,
        COUNT(employee_id) AS total_assigned
    FROM employee_projects
    GROUP BY project_id
)

SELECT
    p.project_name,
    ac.total_assigned
FROM assignment_count ac
JOIN projects p
ON ac.project_id = p.project_id;


----------------------------------------------------------
-- Query 14 : Department Salary Ranking
----------------------------------------------------------

WITH department_salary AS
(
    SELECT
        department_id,
        SUM(salary) AS total_salary
    FROM employees
    GROUP BY department_id
)

SELECT
    department_id,
    total_salary,

    DENSE_RANK() OVER
    (
        ORDER BY total_salary DESC
    ) AS department_rank

FROM department_salary;


----------------------------------------------------------
-- Query 15 : Employee Summary Report
----------------------------------------------------------

WITH employee_summary AS
(
    SELECT

        e.employee_id,
        e.first_name,
        e.last_name,
        d.department_name,
        e.salary

    FROM employees e

    JOIN departments d
    ON e.department_id = d.department_id
)

SELECT *
FROM employee_summary
ORDER BY salary DESC;