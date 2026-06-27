/*
CREATE TABLE employee_projects
(
    employee_id INT,

    project_id INT,

    assigned_date DATE,

    PRIMARY KEY(employee_id,project_id),

    FOREIGN KEY(employee_id)
    REFERENCES employees(employee_id),

    FOREIGN KEY(project_id)
    REFERENCES projects(project_id)
);

INSERT INTO employee_projects

VALUES

(1,1,'2024-01-05'),

(2,3,'2023-08-02'),

(3,2,'2024-02-18'),

(4,5,'2024-04-02'),

(5,4,'2024-05-15'),

(6,1,'2024-01-10'),

(7,2,'2024-02-20'),

(8,4,'2024-05-18'),

(9,5,'2024-04-10'),

(10,3,'2023-08-15');
*/
select * from employee_projects;
