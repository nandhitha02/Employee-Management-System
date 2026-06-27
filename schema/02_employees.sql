/*create table employees(
employee_id serial primary key,
first_name varchar(50) not null,
second_name varchar(50),
email varchar(50) unique not null,
phone_number varchar(15),
hire_date date not null,
salary decimal(10,2) not null,
department_id integer not null,

constraint fk_department
foreign key (department_id) 
references departments(department_id)
);
*/
/*
INSERT INTO employees
(first_name,last_name,email,phone_number,hire_date,salary,department_id)

VALUES

('Rahul','Sharma','rahul@company.com','9876543210','2021-01-10',50000,2),

('Priya','Reddy','priya@company.com','9123456789','2020-02-15',62000,1),

('Arjun','Kumar','arjun@company.com','9988776655','2022-03-18',70000,2),

('Sneha','Patel','sneha@company.com','9876501234','2021-08-19',56000,3),

('Kiran','Rao','kiran@company.com','9011223344','2023-01-20',45000,4),

('Deepa','Iyer','deepa@company.com','9988001122','2022-11-05',52000,5),

('John','David','john@company.com','8899776655','2020-07-25',90000,2),

('Anita','Singh','anita@company.com','9877771234','2021-06-12',65000,6),

('Rohit','Verma','rohit@company.com','9988998877','2023-05-18',47000,7),

('Meena','Das','meena@company.com','8765432109','2022-09-09',61000,8);
*/
--alter table employees
--rename column second_name to last_name;
select * from employees;



