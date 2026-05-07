create schema if not exists expression_demo;
use expression_demo;

create table orders(
order_id int primary key auto_increment,
product_name varchar(100),
quantity int,
price decimal (10,2),
discount_percentage int,
order_date date
); 

select * from orders;

insert into orders (product_name,quantity,price,discount_percentage,order_date)
values
('laptop',2,45000,10,'2025-02-12'),
('mouse',4,35000,5,'2025-02-12'),
('keyboard',4,45000,12,'2026-02-12'),
('monitor',6,65000,15,'2026-03-12'),
('headphone',6,42000,10,'2024-05-12');

select * from orders;

select 
product_name,
quantity * price AS total_cost
from orders;

select 
product_name,
price,
discount_percentage,
price - (price * discount_percentage / 100) AS price_after_discount
from orders;

select *
from orders
where price * quantity > 20000;

select *
from orders
where order_date > date_sub(curdate(), interval 30 day);

select 
upper(product_name) AS product_UPPER,
round(price / 12,2) AS Monthly_Installment
from orders;

select
product_name,
price,
(price > 5000) AS expensive
from orders;

