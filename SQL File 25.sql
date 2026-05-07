create database if not exists join_demo;
use join_demo;

create table department(
dept_id int  auto_increment primary key,
dept_name varchar(100) not null,
location varchar (100)
);

create table employes(
emp_id int auto_increment primary key,
emp_name varchar(100) not null,
dept_id int,
salary decimal(10,2),
foreign key (dept_id) REFERENCES department(dept_id)
);

insert into department (dept_name,location)
values
('hr','pune'),
('finance','mumbai'),
('it' ,'delhi');

insert into employes (emp_name,dept_id,salary)
values
('amit',1,50000.00),
('rita',2,400.00),
('siya',null,3400.00);

select * from department;
select * from employes;

-- inner join - returns only the rows that have matching values in both tables 

select
e.emp_id,
e.emp_name,
d.dept_name,
d.location,
e.salary
from employes AS e
INNER JOIN department AS d
on e.dept_id = d.dept_id;

-- explanation:
-- only employees having a valid department_id appear.
-- employee "amit" (dept_id = null) will not appear.
-- department with no employes(line 'marketing' and 'sales') will also be excluded

-- left join 
-- left join returns all rows from the left table
-- and the matching rows from the right table
-- if there's no match null values appear from right table column.

select
e.emp_id,
e.emp_name,
d.dept_name,
d.location,
e.salary
from employes AS e
LEFT JOIN department AS d
on e.dept_id = d.dept_id;


-- right join returns all rows from the right table
-- and the matching rows from the left side table
-- if there's no match null values appear from the right table column.
select
e.emp_id,
e.emp_name,
d.dept_name,
d.location,
e.salary
from employes AS e
RIGHT JOIN department AS d
on e.dept_id = d.dept_id;


-- full outer join 
-- mysql does not have a full outer join keyword.
-- but we van acheive the same using union of left join and right join.

select
e.emp_id,
e.emp_name,
d.dept_name,
d.location,
e.salary
from employes AS e
LEFT JOIN department AS d
on e.dept_id = d.dept_id

UNION

select
e.emp_id,
e.emp_name,
d.dept_name,
d.location,
e.salary
from employes AS e
RIGHT JOIN department AS d
on e.dept_id = d.dept_id;


-- FIND TOTAL SALARY PAID PER DEPARTMENT USING INNER JOIN 
select
d.dept_name,
SUM(e.salary) AS total_salary
from employes as e 
INNER JOIN  department as  d 
ON e.emp_id = d.dept_id
GROUP BY d.dept_name;

-- list all department and numbers of employees (left join)
select
d.dept_name,
COUNT(e.emp_id) AS total_employes
from department AS d
LEFT JOIN employes AS e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- find employes not assigned to any department(left join + is null)
SELECT
e.emp_name,
e.salary
from employes AS e 
LEFT JOIN department AS d
ON e.emp_id = d.dept_id
where d.dept_id IS NULL;

-- find department with no employes(right join + null)
select
d.dept_name,
d.location
from employes AS e
right join department AS d
on e.emp_id = d.dept_id
where e.emp_id is null;



