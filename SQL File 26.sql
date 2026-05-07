create database if not exists intersection_demo;
USE intersection_demo;

create table sales_team (
emp_id int auto_increment primary key,
emp_name varchar(50),
city varchar (50)
);

create table marketing_team (
emp_id int auto_increment primary key,
emp_name varchar(50),
city varchar (50)
);

insert into sales_team (emp_name,city)
values
('amit','mumbai'),
('siya','delhi'),
('diya','pune'),
('oriya','bombay');

insert into marketing_team (emp_name,city)
values
('shamta','mumbai'),
('riya','delhi'),
('saniya','banalore'),
('oriya','bombay');

select * from sales_team;
select * from marketing_team;

-- intersection means common records existing in both tables
-- mysql doesnt have the intersect keyword

-- INTERSECTION USING insert
-- WE SELECT RECORDS FROM SALE_TEAM WHERE EMP_NAME EXISTS IN MARKETING_TEAM

select emp_name,city
from sales_team
WHERE emp_name IN (
SELECT emp_name  FROM marketing_team
);

select s.emp_name, s.city
from sales_team AS s
WHERE EXISTS (
select 1
from marketing_team AS m
where m.emp_name = s.emp_name
);

-- INTERSECTION ON MULTIPLE COLUMNS
 -- FIND employees common in both teams having same emp_name and city
 
 select emp_name,city
 from sales_team
 where (emp_name,city) IN (
 select emp_name,city
 from marketing_team
 );
 
 -- using exists with multiple conditions
 -- similar intersection using exists but with multiple conditions 
 
 select s.emp_name,city
 from sales_team s
 where exists (
 select 1
 from marketing_team m
 where m.emp_name = s.emp_name
 and m.city = s.city
 );
 
 -- intersection using inner join
 
 select s.emp_name,s.city
 from sales_team s
 INNER JOIN marketing_team m 
 ON s.emp_name = m.emp_name AND s.city = m.city;
 
 explain select emp_name,city from sales_team where emp_name in (select emp_name from marketing_team);
 explain select s.emp_name, s.city from sales_team s where exists (select 1 from marketing_team m where m.emp_name = s.emp_name);
 
 -- difference between in and exists in null handling 
 
 insert into marketing_team (emp_name,city) values (null,'hyderabad');
 
 -- using in
 select emp_name,city
 from sales_team
 where emp_name in (
 select emp_name from marketing_team
 );
 
 -- using exists 
 select s.emp_name, s.city
 from sales_team s
 where exists (
 select 1 from marketing_team m
 where m. emp_name = s.emp_name
 );