create schema if not exists customer_demo;
use customer_demo;

create table customer (
order_id int primary key auto_increment,
customer_name varchar(100),
product_name varchar(100),
quantity int,
price decimal (10,2),
order_date date
);

insert into customer (customer_name,product_name,quantity,price,order_date)
values
('sohail','iphone',1,78000.00,'2024-01-15'),
('zaki','charger',4,1000.00,'2024-02-15'),
('saad','cover',4,2000.00,'2024-01-16'),
('anshal','phone',1,68000.00,'2024-03-12'),
('umar','vodaphone',7,88000.00,'2024-01-15'),
('sameer','mouse',3,12000.00,'2025-06-15'),
('kabir','earphones',9,2000.00,'2026-07-18'),
('armaan','headset',18,30000.00,'2024-05-19'),
('sohail','iphone',2,98000.00,'2024-01-15'),
('hadir','phone',5,78000.00,'2026-06-11');

select * from customer;

select
customer_name,
product_name,
quantity * price as total_amount
from customer;

select *
from customer
 where quantity * price  > 4000;
 
 select 
product_name,
total_amount,
discount_percentage,
price - (price * discount_percentage / 100) AS price_after_discount
from customer;

update customer set percentage = '10' where order_id = '10';

select customer_name,product_name,quantity*price AS total_amount,
quantity*price*0.18 AS tax
from customer;

select
product_name,
price,
ROUND(price * 0.10,2) AS '10% discount'
from customer;

select * from customer order by price ASC;

SELECT *
FROM customer
ORDER BY price DESC;

SELECT *
FROM customer
ORDER BY customer_name ASC;

select 
product_name,
SUM(quantity) AS total_quantity_ordered
FROM customer
GROUP BY product_name
ORDER BY total_quantity_ordered DESC;

select
product_name,
avg(price)  AS avg_price
from customer;

SELECT
product_name,
SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY product_name;

SELECT
product_name,
AVG(price) AS average_price
FROM customer
GROUP BY product_name;

select
customer_name,
quantity
from customer;

SELECT
customer_name,
MAX(price) AS highest_order_amount
FROM customer
GROUP BY customer_name;


SELECT
customer_name,
MIN(price) AS lowest_order_amount
FROM customer
GROUP BY customer_name;

select *
from customer
where price < 100000;

-- 18,20,8
