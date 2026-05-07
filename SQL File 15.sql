create schema if not exists sales_db;
use sales_db;

create table employes (
emp_id int primary key auto_increment,
name varchar(100),
department varchar(100),
salary decimal (10,2)
);

insert into employes ( name,department,salary)
values ('semaa','it',45000),
('priya','hr',55000),
('riya','dw',66000),
('siya','dm',75000),
('diya','software',85000),
('viya','finance',95000),
('oiya','hr',85000),
('miya','sales',25000),
('riya','java',36000);

select * from employes;

create table department (
dept_id int primary key auto_increment,
name varchar(100),
location varchar(100)
);

insert into department (name,location)
values ('oviya','nibm'),
('riya','mumbai'),
('bilal','pune'),
('seema','indore'),
('ayesha','mumbai');

select * from department;

-- 6
select name ,salary from employes where salary >50000;

-- 7
select * from employes ORDER BY salary desc
limit 3;

-- 8
select * from employes ORDER BY salary asc
limit 5;

-- 9
select name,department from employes order by name asc limit 4;

-- 10
SELECT
department,
SUM(salary) AS total_salary
from employes
GROUP BY department 
HAVING SUM(salary)>10000;

-- 11
SELECT
department,
AVG(salary) AS avg_salary
from employes
GROUP BY department
LIMIT 2;

-- 12 Display departments and the count of employees in each department, but only show 
-- departments where count is greater than 3

select 
department,
count(*) AS employes_count
from employes
GROUP BY department
HAVING COUNT(*) > 3;

-- 13 Retrieve all employees and display a new column 'Salary_Status' that shows 'High' 
-- if salary > 70000, 'Medium' if between 40000 and 70000, else 'Low'

select 
case 
when salary > 70000 then 'high'
when salary between 40000 and 70000 then 'medium'
else 'low'
end as salary
from employes;

-- 14 Display employee names, salaries, and a remark column where:'Bonus Eligible' 
-- if salary > 80000, 'No Bonus' otherwise.

select
name,
salary,
case
when salary > 8000 then 'bonus eligible'
else 'no bonus'
end AS remark
from employes;


-- 15 ) Create another table named 'contract_employees' 
-- with columns:emp_id (INT), emp_name (VARCHAR(100)), department (VARCHAR(50)), salary (DECIMAL(10,2)).

create table contract_employes (
emp_id int primary key auto_increment,
emp_name varchar(100),
department varchar(100),
salary decimal(10,2)
);

-- 16 Insert at least 5 records into 'contract_employees' table with a few departments common to 'employees'

insert into contract_employes (emp_name,department,salary)
values ('saniya','it',4500),
('arsheen','finance',6600),
('razina','dw',5500),
('khatija','software',8000),
('faiza','dm',9000);

-- 17 Combine all employee names and departments from both 'employees' and 'contract_employees' tables.

select
name AS employes_name,department
from employes
union
select
emp_name AS employes_name,department
from contract_employes;

-- 18 Combine all employee names from both tables, but display unique names only.

select 
name AS employes_name
from employes
union all
select
emp_name AS employes_name
from contract_employes;

-- 19 Combine the records of both tables and show only the first 5 results.

select * from employes,contract_employes limit 5;

-- 20 ) Display total number of employees in each department (from both permanent and contract tables) 
-- but show only those departments having total employees greater than 2.





