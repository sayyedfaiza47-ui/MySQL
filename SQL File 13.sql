create schema if not exists exists_demo;
use exists_demo;

create table customers(
cust_id int primary key,
name varchar(100)
);

create table orders (
order_id int,
cust_id int,
amount decimal(10,2)
);

insert into customers values
(1,'amit'),
(2,'sumit'),
(3,'rupit');

select * from customers;

insert into orders values
(101,1,1200),
(102,3,1100);

select * from orders;

-- select customers who made at least one order

select name from customers c
where exists (
select 1 from orders o
where o.cust_id = c.cust_id
);
