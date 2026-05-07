create schema if not exists groupby_demo;
use groupby_demo;

create table groupby(
emp_id int primary key auto_increment,
name varchar(100),
department varchar(100),
salary decimal(10,2)
);

insert into groupby (name,department,salary)
values
('priya','IT',45000),
('riya','MARKETING',55000),
('sneha','FINANCE',75000),
('neha','IT',65000);

select * from groupby;

-- basic group by

select
department,
AVG(salary) AS avg_salary
from groupby
GROUP BY department;

select 
department,
count(*) AS total_employee
from groupby
GROUP BY department;

select
department,
sum(salary) AS total_salary_budget
from groupby
GROUP BY department;