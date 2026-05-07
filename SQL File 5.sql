create schema if not exists select_practice;
use select_practice;

create table employee (

emp_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
dep varchar(100),
salary decimal(10,2),
joining_date date
);

insert into employee (first_name,last_name,dep,salary,joining_date)
value('saba','shaikh','IT',150000.00,'2025-01-12'),
('daba','khan','markerting',450000.00,'2026-06-12'),
('rida','shaikh','finance',600000.00,'2024-07-14'),
('neha','sharma','data',70000.00,'2023-04-15'),
('priya','komal','science',5000.00,'2022-03-18');
select* from employee;

select first_name,last_name, salary FROM employee;

select 
 first_name AS 'first name',
last_name AS 'last name'
from employee;

select 
concat (first_name, ' ',last_name) 'full name',
dep AS 'department'
from employee; 

select
first_name,
'active employees' AS status
from employee;

select
first_name,
salary,
ROUND(salary * 0.10,2) AS '10% bonus'
from employee;

select
UPPER(dep) AS 'department (capital)'
from employee;

select distinct dep from employee;
