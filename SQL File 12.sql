create schema if not exists union_demo;
use union_demo;

create table online_sales (
sale_id int ,
product varchar(100),
amount decimal(10,2)
);

create table store_sales (
sale_id int,
product varchar(100),
amount decimal(10,2)
);

insert into online_sales 
values
(1,'laptop',4400),
(2,'mouse',1200),
(3,'laptop',54000);

select * from online_sales;

insert into store_sales
values
(3,'laptop',54000),
(4,'keypad',3000);

select * from store_sales;

-- union (removes duplicate)
select* from online_sales
union
select* from store_sales;

-- union all (keeps deplicate)
select* from online_sales
union all
select* from store_sales;
