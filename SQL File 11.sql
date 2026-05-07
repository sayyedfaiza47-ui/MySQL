create schema if not exists limit_demo;
use limit_demo;

create table customer123 (
customer_id int primary key auto_increment,
name varchar(100),
city varchar(100),
purchase_amount decimal (10,2)
);

insert into customer123(name,city,purchase_amount)
values
('amit','pune',1200),
('priya','mumbai',2300),
('siya','delhi',200),
('diya','indore',11000),
('riya','mumbai',40000);

select * from customer123;

-- get top 3 customers
select * from customer123 ORDER BY purchase_amount desc limit 3;

-- get bottom 2 customers
select * from customer123 ORDER BY purchase_amount ASC limit 2;

-- pagination concept

select * from customer123 limit 2 OFFSET 2;

select * from customer123 limit 2 OFFSET 0;

select * from customer123 limit 2 OFFSET 4;