create database if not exists datetime_demo;
use datetime_demo;

create table orders120 (
order_id int auto_increment primary key,
customer_name varchar(100),
order_date datetime
);

insert into orders120(customer_name,order_date)
values
('amit','2025-11-22 10:30:00'),
('riya','2024-12-23 11:40:00'),
('siya','2026-10-21 12:50:22');

select * from orders120;

-- EXTRACTING PARTS OF THE DATE IF YOU WANT TO SEE DATE OR MONTH OR YEAR 
       SELECT
       name,
       order_date,
       YEAR(order_date)AS order_year,
       MONTH(order_date)AS order_month,
       DAY(order_date)AS order_day,
       HOUR(order_date)AS order_hour
       from orders120;
       
       -- USING CURRENT DATE AND TIME FUNCTION IT WILL SHOW CURRENT DATE TIME
       SELECT NOW();
       SELECT CURDATE();
       SELECT CURTIME();
       
       -- USING DATE ADD ,DATEDIFF, AND DATE FORMAT
       SELECT
       name,
       DATE_ADD(order_date,INTERVAL 7 DAY)AS delivery_date,
       DATEDIFF(NOW(),order_date)AS days_since_order,
       DATE_FORMAT(order_date,'%d-%m-%y %h:%i')AS formatted_date
       from orders;



