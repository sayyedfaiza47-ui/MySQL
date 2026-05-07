create schema if not exists having_demo;
use having_demo;

create table orders (
order_id int primary key auto_increment,
product_name varchar(100),
quantity int,
price decimal(10,2)
);

insert into orders (product_name,quantity,price)
values
('laptop',2,45000),
('mouse',5,4000),
('keyboard',6,12000),
('monitor',6,55000),
('cpu',3,49000),
('laptop',1,25000);

select * from orders;

-- having used after GROUP by
select
product_name,
sum(quantity) AS total_quantity
from orders
GROUP BY product_name
HAVING sum(quantity) >=3;

-- having with expression
select
product_name,
sum(quantity * price) AS revenue
from orders
GROUP BY product_name
HAVING revenue > 50000;


