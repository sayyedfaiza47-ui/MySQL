create database if not exists string_demo;
use string_demo;

-- create table 
create table customers(
id int  auto_increment primary key,
first_name varchar(100),
last_name varchar(100),
city varchar(100)
); 

insert into customers(first_name,last_name,city)
values
('amit','sharma','pune'),
('riya','mehta','mumbai'),
('rahu','verma','delhi');

select * from customers;

select 'customer list:' AS message;

-- string concatenation using concat()
select concat(first_name,' ',last_name) AS full_name from customers;

-- combining literal and column
select concat('MR./MRS.',first_name,' ' ,last_name) AS gretting from customers;

-- using string functions
select
first_name,
UPPER(last_name) AS upper_name,
LOWER(city) AS lower_city,
LENGTH(first_name) AS name_lenght,
SUBSTRING(first_name,1,3) AS first_three_letters
from customers;

-- using trim and replace
select
TRIM('         HELLO WORLD            ') AS trimed,
REPLACE('mysql database','database','workbench') AS replaced_text;

