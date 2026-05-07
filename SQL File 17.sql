CREATE DATABASE if not exists numeric_demo;
USE numeric_demo;

Create Table products(
id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100),
price DECIMAL(10,2),
discount DECIMAL(5,2)
);

Insert into products(product_name,price,discount)
VALUES('Laptop',32000.99,10.5),
       ('Tablet',18999.45,5.75),
       ('Mouse',799.99,NULL);
       
	select*from products;
       
       -- BASIC ARITHEMTIC OPERATIONS FOR FINDING DISCOUNTS
       
SELECT
	product_name,
	price,
	discount,
	price-(price*discount/100)AS discounted_price
	from products;
       
       -- USING ROUND,CEIL,FLOOR FUNCTION
       
SELECT
	product_name,
	ROUND(price,2)AS rounded_value,
	CEIL(price)AS celling_value,
	FLOOR(price)AS floor_value
	from products;
       
       -- using power,sqrt,mod
       
select
	price,
	power(price,2) AS squared_price,
	sqrt(price) AS sqrt_price,
	mod(price,2) AS remainder
	from products;
       
       
       
       
       
       
       
       
       
       
       
       
       