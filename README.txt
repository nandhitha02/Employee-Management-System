# Employee Management Database System

## Overview

The **Employee Management Database System** is a PostgreSQL-based relational database project developed to simulate a real-world employee management application.

The project demonstrates database design, SQL programming, data analysis, and database administration concepts including normalization, indexing, views, functions, triggers, and transactions.

This project was built to strengthen practical database development skills for Database Developer, SQL Developer, and Junior DBA roles.

---

## Technologies Used

* PostgreSQL
* pgAdmin 4
* SQL
* PL/pgSQL
* dbdiagram.io

---

## Project Features

* Relational Database Design
* Entity Relationship Diagram (ER Diagram)
* Table Creation using Primary and Foreign Keys
* Sample Data Population
* Advanced SQL Queries
* Views
* Indexes
* PL/pgSQL Functions
* Triggers
* Transactions (COMMIT, ROLLBACK, SAVEPOINT)

---

## Database Schema

The database consists of the following tables:

* Departments
* Employees
* Projects
* Employee_Projects
* Salary_History

---

## Folder Structure

```
Employee-Management-System
│
├── schema
├── sample_data
├── queries
├── database_objects
├── diagrams
├── screenshots
└── README.md
```

---

## Database Objects

### Views

* Employee Summary
* Employee Project Details
* Department Salary Summary
* Active Projects
* Employee Salary History

### Indexes

* Employee Email Index
* Department Index
* Salary Index
* Project Status Index
* Salary History Employee Index

### Functions

* get_department_employee_count()
* get_department_total_salary()
* get_employee_full_name()
* get_average_salary()
* get_project_employee_count()

### Trigger

* Automatic Salary Audit Trigger

Whenever an employee's salary is updated, a new record is automatically inserted into the Salary_History table.

### Transactions

Examples included:

* COMMIT
* ROLLBACK
* SAVEPOINT

---

## Advanced SQL Concepts Demonstrated

* INNER JOIN
* LEFT JOIN
* GROUP BY
* HAVING
* Aggregate Functions
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions
* Views
* Indexing
* Functions
* Triggers
* Transactions

---
## Screenshots

### 1. Database Tables

![Database Tables](screenshots/01_database_tables.png)

---

### 2. ER Diagram

![ER Diagram](diagrams/ER_Diagram.png)

---

### 3. Departments Data

![Departments Data](screenshots/02_departments_data.png)

---

### 4. Employees Data

![Employees Data](screenshots/03_employees_data.png)

---

### 5. Projects Data

![Projects Data](screenshots/04_projects_data.png)

---

### 6. Views

![Views](screenshots/05_views.png)

---

### 7. Indexes

![Indexes](screenshots/06_indexes.png)

---

### 8. Functions

![Functions](screenshots/07_functions.png)

---

### 9. Trigger Test

![Trigger Test](screenshots/08_trigger_test.png)

---

### 10. Transactions

![Transactions](screenshots/09_transactions.png)

---

### 11. Advanced SQL Queries

![Advanced SQL Queries](screenshots/10_query_results.png)

---

## Learning Outcomes

Through this project, I gained practical experience in:

* Designing normalized relational databases
* Writing complex SQL queries
* Optimizing queries using indexes
* Implementing reusable database functions
* Automating business logic with triggers
* Managing transactions using COMMIT, ROLLBACK, and SAVEPOINT
* Applying PostgreSQL best practices

---

## Future Improvements

* Role-based access control
* Stored procedures for HR operations
* Database backup and restore scripts
* Performance tuning using EXPLAIN ANALYZE
* Additional reporting dashboards

---

## Author

**Nandhitha**

Built as part of my Database Developer learning journey using PostgreSQL.
