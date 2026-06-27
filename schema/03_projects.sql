/*
CREATE TABLE projects
(
    project_id SERIAL PRIMARY KEY,

    project_name VARCHAR(150) NOT NULL,

    start_date DATE,

    end_date DATE,

    budget DECIMAL(15,2),

    status VARCHAR(30)
);

INSERT INTO projects
(project_name,start_date,end_date,budget,status)

VALUES

('Payroll System','2024-01-01','2024-12-31',1200000,'Active'),

('ERP Upgrade','2024-02-15','2025-02-15',4500000,'Active'),

('HR Portal','2023-08-01','2024-03-30',900000,'Completed'),

('Inventory System','2024-05-10',NULL,2500000,'Active'),

('Customer Analytics','2024-04-01',NULL,3500000,'Planning');
*/
select * from projects;