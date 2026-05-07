CREATE DATABASE IF NOT EXISTS datetime_demo;
USE datetime_demo;
CREATE TABLE orders66(
order_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
order_date DATETIME
);
INSERT INTO orders66(name,order_date)
VALUES('Saniya','2025-11-22 10:30:00'),
       ('Faiza','2025-11-18 09:15:00'),
       ('Arshin','2025-10-05 16:45:00');
       select*from orders66;
       
       -- EXTRACTING PARTS OF THE DATE IF YOU WANT TO SEE DATE OR MONTH OR YEAR 
       SELECT
       name,
       order_date,
       YEAR(order_date)AS order_year,
       MONTH(order_date)AS order_month,
       DAY(order_date)AS order_day,
       HOUR(order_date)AS order_hour
       from orders66;
       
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
       from orders66;