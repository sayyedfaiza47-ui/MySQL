-- create schema for where clause 

create schema if not exists where_demo;
use where_demo;

create table customers (
cus_id int primary key auto_increment,
name varchar(100),
city varchar(100),
age int,
purchase_amount decimal(10,2),
last_purchase_date date
);

insert into customers (name,city,age,purchase_amount,last_purchase_date)
values ('arti','pune',28,15000,'2025-01-10'),
('parti','mumbai',30,18000,'2026-02-10'),
('neha','delhi',25,23000,'2024-03-12');
select * from customers;

select * from customers where city = 'pune';

select * from customers where age  > 30;

select *
from customers
where city = 'mumbai' AND age > 25;

select *
from customers
where city = 'pune' OR purchase_amount > 15000;

select *
from customers
where age between 25 AND 40;

select * 
from customers
where name like 'A%';

select *
from customers
where  city IN ('pune','delhi');

select *
from customers
where not city = 'mumbai';

select *
from customers
where purchase_amount IS NOT NULL;


