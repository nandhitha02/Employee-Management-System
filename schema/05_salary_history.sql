/*
CREATE TABLE salary_history
(
    salary_history_id SERIAL PRIMARY KEY,

    employee_id INT,

    old_salary DECIMAL(10,2),

    new_salary DECIMAL(10,2),

    changed_on DATE,

    FOREIGN KEY(employee_id)
    REFERENCES employees(employee_id)
);
*/

INSERT INTO salary_history
(employee_id,old_salary,new_salary,changed_on)

VALUES

(1,45000,50000,'2023-12-31'),

(2,58000,62000,'2024-01-01'),

(3,65000,70000,'2024-02-01'),

(4,50000,56000,'2024-01-20'),

(5,40000,45000,'2024-03-01');