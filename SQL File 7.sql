create schema if not exists order_demo;
use order_demo;

create table sales(
sales_id int primary key auto_increment,
product varchar(100),
quantity int,
price decimal (10,2),
sales_date date
); 

select * from sales;

insert into sales (product,quantity,price,sales_date)
values
('laptop',2,45000,'2024-01-11'),
('mouse',4,35000,'2025-02-12'),
('keyboard',4,45000,'2026-03-13'),
('monitor',6,65000,'2023-04-14'),
('laptop',2,45000,'2024-01-11'),
('headphone',6,42000,'2022-05-15');

select * from sales;

-- order by single column
select * from sales order by price ASC;

-- order by single column
select * from sales order by price DESC;

-- order by multiple column
select * from sales order by product ASC, price DESC;

select
product,
quantity * price AS total_amount
from sales
order by total_amount DESC;


