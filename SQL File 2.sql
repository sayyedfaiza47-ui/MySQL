CREATE DATABASE employee_db;
USE employee_db;

CREATE TABLE employee_s(
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)  
);

INSERT INTO employee_s(first_name, last_name, department, salary) 
VALUES('abid', 'shaikh', 'bba', 80000.00), 
      ('saif', 'khan', 'bca', 50000.00);

SELECT * FROM employee_s;  

-- 1st name and salary of the employee_s
select first_name,salary
from employee_s;

ALTER TABLE employee_s
SELECT first_name from employee_s WHERE department='bba';

ALTER TABLE employee_s
select first_name from employee_s WHERE salary >70000 ;

-- add column 
ALTER TABLE employee_s
ADD COLUMN year_of_experience INT AFTER last_name;
DESCRIBE employee_s
select * from employee_s;
    
UPDATE employee_s SET year_of_experience = 6 WHERE employee_id = '1';
UPDATE employee_s SET year_of_experience = 8 WHERE employee_id ='2';

select * from employee_s;    

ALTER TABLE employee_s
select first_name from employee_s WHERE year_of_experience>4;

-- sort data

ALTER TABLE employee_s

SELECT * FROM employee_s
ORDER BY salary DESC;

select * from employee_s
order by first_name ASC;

ALTER TABLE employee_s
INSERT INTO employee_s(first_name,last_name,department,salary)
  VALUES('faiza','sayyed','MBA',90000.00);
   SELECT *FROM employee_s;
   
   select * from employee_s
   select first_name from employee_s where department = 'MBA';
   
   select count(*) as total_employees from employee_s;

select AVG(salary) AS average_salary from employee_s;

select* from employee_s;

select
MAX(salary) AS max_salary,
MIN(salary) AS min_salary
    FROM employee_s;
    
	SELECT
    department,
    COUNT(*) AS employee_count from employee_s 
    GROUP BY department;

alter table employee_s
ADD column email varchar(100);

select * from employee_s;

  UPDATE employee_s SET email = 'abidshaikh.com' WHERE employee_id = 1;
  UPDATE employee_s SET email = 'khan21.com' WHERE employee_id = 2;
  UPDATE employee_s SET email = 'sayyedfaiza47.com' WHERE employee_id = 3;
    SELECT *FROM employee_s;
    
    select first_name,last_name,email from employee_s where year_of_experience>5;
    
    alter table employee_s
    ADD column hire_date  date;
    
    select * from employee_s;
    
    INSERT INTO employee_s (first_name,last_name,year_of_experience,department,salary,email,hire_date)
    VALUES('abid', 'shaikh', 4 , 'bba', 80000.00,'abidshaikh.com','2024-01-01'), 
      ('saif', 'khan', 'bca', 5 , 50000.00,'kahn21.com','2025-03-06'),
      ('faiza','sayyed','MBA', 6 , 90000.00,'sayyedfaiza47.com','2026-05-01');

select * from employee_s;

INSERT INTO employee_s (first_name,last_name,year_of_experience,department,salary,email,hire_date)
    VALUES('abid', 'shaikh', 4 , 'bba', 80000.00,'abidshaikh.com','2024-01-01'), 
      ('saif', 'khan', 5 , 'bca',  50000.00,'kahn21.com','2025-03-06'),
      ('faiza','sayyed', 6 ,'MBA',  90000.00,'sayyedfaiza47.com','2026-05-01');
select * from employee_s;

delete from employee_s 
where employee_id = 1;

select * from employee_s;

delete from employee_s 
where employee_id = 2;

delete from employee_s 
where employee_id = 3;

select * from employee_s;

delete from employee_s 
where employee_id = 4;

select * from employee_s;

select * from employee_s where hire_date = '2024-01-01';

alter table employee_s;

insert into employee_s(first_name,last_name,year_of_experience,department,salary,email,hire_date)
values('jane','smith',7,'mcom',3000.00,'jsm.com','2022-07-08'),
('michael','johnson',8,'dw',1000.00,'mj.com','2023-04-06');
select * from employee_s;


update employee_s set salary = 70000.00 where first_name = 'jane';

SET SQL_SAFE_UPDATES = 1;
update employee_s set salary = 70000.00 where first_name = 'jane';
 SET SQL_SAFE_UPDATES = 1;


SET SQL_SAFE_UPDATES = 14;
update employee_s set salary = 70000.00 where first_name = 'jane' and last_name = 'smith';

SET SQL_SAFE_UPDATES = 0;
update employee_s set salary = 70000.00 where first_name = 'jane' and last_name = 'smith';
SET SQL_SAFE_UPDATES = 1;

select * from employee_s;

SET SQL_SAFE_UPDATES = 0;
update employee_s set department ='marketing' where first_name = 'michael' and last_name = 'johnson';
SET SQL_SAFE_UPDATES = 1;

desire * employee_s;

select * from employee_s;

delete from employee_s where employee_id = 12;

select * from employee_s;
 
 
 alter table employee_s;
 add column bonus decimal(10,2);

 add column bonus decimal(10.2);
 
 alter table employee_s
 add column bonus decimal(10,2);
 
 select * from employee_s;
 
 