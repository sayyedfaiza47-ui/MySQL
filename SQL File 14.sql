create schema if not exists case_demo;
use case_demo;

create table employees (
emp_id int primary key auto_increment,
name varchar(100),
salary decimal (10,2)
);

insert into employees (name,salary)
values
('divya',55000),
('siya',45000),
('riya',80000),
('seema',3000);

select * from employees;

-- case WHEN for grade

select
name,
salary,
case 
when salary >=70000 THEN 'high'
when salary >=50000 THEN 'medium'
else 'low'
end as salary_grade 
from employees;
