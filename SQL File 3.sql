-- create schema for select clause

create schema if not exists select_demo;
use select_demo;

create table employees (
emp_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
department varchar(100),
salary decimal(10,2),
joining_date date
);

insert into employees(first_name,last_name,department,salary,joining_date)
values('faiza','sayyed','It',70000.00,'2021-01-15'),
('falak','shaikh','ba',60000.00,'2022-02-16'),
('mariyam','khan','bca',80000.00,'2023-03-17'),
('ayesha','sayyed','bba',90000.00,'2025-04-18');

select * from employees;

select first_name,last_name, salary FROM employees;

select
first_name AS 'first_name',
last_name AS 'last_name',
salary AS 'monthly salary'
from employees;

select 
concat(first_name,' ', last_name) AS 'Full Name',
department AS 'dept'
from employees;


-- static values

select
first_name,
'active employees' AS status,
2025 AS fiscal_year
from employees;

-- function and atiases

select * from employees;
select
first_name,
salary,
ROUND(salary * 0.10,2) AS '10% bonus',
UPPER(department) AS 'department (capital)'
from employees;

select distinct department from employees;

