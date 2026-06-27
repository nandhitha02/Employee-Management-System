/*CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);


ALTER TABLE departments 
    add constraint departments_department_name_key unique (department_name),
	ALTER column location set not null,
	add column created_at timestamp default current_timestamp;

INSERT INTO departments
(department_name,location)

VALUES

('HR','Bangalore'),

('IT','Hyderabad'),

('Finance','Chennai'),

('Marketing','Mumbai'),

('Operations','Delhi'),

('Admin','Pune'),

('Sales','Kolkata'),

('Support','Noida'),

('Legal','Ahmedabad'),

('Research','Mysore');
*/
select * from departments;
--truncate table departments cascade;
--TRUNCATE TABLE departments RESTART IDENTITY CASCADE;
