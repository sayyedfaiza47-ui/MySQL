-- 1. Create a database named 'companyDB'. 

create database companys_db;
use companys_db;

-- 2. Create a table 'employees' with columns: emp_id (INT),
-- name (VARCHAR(50)), department (VARCHAR(50)), salary (INT), experience (INT)

create table employees7 (
emp_id int primary key auto_increment,
name varchar(50),
department varchar(50),
salary int,
experience int
);

-- 3. Insert at least 10 records into 'employees' table with varying departments, salaries, and experiences.

insert into employees7 (name,department,salary,experience)
values
('saniya','it',4500,3),
('arsheen','finance',6600,4),
('razina','dw',5500,5),
('khatija','software',8000,2),
('faiza','dm',9000,8),
('samina','java',4500,4),
('arshiya','software',4400,3),
('simab','it',30000,2),
('zaniab','bba',5000,4),
('kulsum','bca',25000,3);

-- 4. Display all employee details.

select * from employees7;

-- 5. Display only the names and departments of all employees. 

select name,department from employees7;

-- 6. Display the names and salaries of employees who earn more than 50000.

select name,salary from employees7 where salary > 10000;

-- 7. Display all employees who work in the 'IT' department. 

select name from employees7 where department='it';

-- 8. Display all employees whose name starts with the letter 'A'.

select name  from employees7 WHERE name LIKE 'A%';

-- 9. Display all employees who have more than 5 years of experience.

select name from employees7 where experience > 5;

-- 10. Display employees whose salary is between 40000 and 70000.

select * from employees7 where salary between 40000 and 70000;

 -- 11. Display employees who belong to either 'HR' or 'Finance' department.
 
 select * from employees7 
where department IN ('it','finance');

-- 12. Display employees whose names end with the letter 'n'.

select name from employees7 where name like '%n';

-- 13. Display employees sorted by their salary in descending order

select * from employees7 order by salary  DESC;

-- 14. Display the top 3 highest paid employees. 

select * from employees7 order by salary desc
limit 3;

-- 15. Display the 2 lowest paid employees

select * from employees7 order by salary ASC
limit 2;

-- 16. Display employees with salary greater than the average salary. 

SELECT *
FROM employees7
WHERE salary > (
    SELECT AVG(salary)
    FROM employees7
);

-- 17. Display total salary expenditure of the company. 

select 
sum(salary) AS total_salary_expenditure
from employees7;

-- 18. Display total number of employees in the company.

select 
count(*) AS total_employees
from employees7;

-- 19. Display the average salary of employees in each department. 

select
department, 
AVG(salary) AS avg_salary
from employees7 
GROUP BY department;

-- 20. Display the maximum and minimum salary in each department. 
select
department,
max(salary) AS max_salary,
min(salary) AS min_salary
from employees7
group by department;

--  21. Display total number of employees in each department

select 
count(*) total_employees
from employees7;

-- 22. Display departments having more than 3 employees

SELECT department
FROM employees7
GROUP BY department
HAVING COUNT(*) > 3;


-- 23. Display departments whose average salary exceeds 60000.

select department,
AVG(salary) AS avg_salary
from employees7
GROUP BY department
having avg(salary)>60000;

-- 24. Display employees who are in departments with total salary greater than 200000.

select
department,
SUM(salary) AS total_salary
from employees7
group by department
having sum(salary)>2000;

-- 25. Display the count of employees grouped by experience years. 

-- 26. Display average experience of employees grouped by department.

-- 27. Display only departments that have more than 2 employees with salary greater than 50000.
SELECT 
    department,
    COUNT(*) AS employee_count
FROM employees7
WHERE salary > 50000
GROUP BY department
HAVING COUNT(*) > 2;

-- 28. Display department names along with total number of employees sorted by employee count descending. 
SELECT 
    department,
    COUNT(*) AS total_employees
FROM employees7
GROUP BY department
ORDER BY total_employees DESC;

-- 29. Display department names and their average salaries in ascending order of average salary.
SELECT 
    department,
    AVG(salary) AS avg_salary
FROM employees7
GROUP BY department
ORDER BY avg_salary ASC;

 -- 30. Display all departments having average experience greater than 4 years. 
 
 -- 31. Display total employees having salary less than the average salary across company.
 SELECT 
    COUNT(*) AS total_employees
FROM employees7
WHERE salary < (SELECT AVG(salary) FROM employees7);

 -- 32. Display employee names with 10% bonus added to their salaries.
 SELECT 
    name,
    salary,
    salary * 1.10 AS salary_with_bonus
FROM employees7;
 
-- 33. Display employee names and their new salary after applying 15% tax deduction
SELECT 
    name,
    salary,
    salary * 0.85 AS salary_after_tax
FROM employees7;

-- 34. Display employee names along with their salary category:
-- 'High' if >70000, 'Medium' if between 40000-70000, else 'Low'. 
SELECT 
    name,
    salary,
    CASE 
        WHEN salary > 70000 THEN 'High'
        WHEN salary BETWEEN 40000 AND 70000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees7;

-- 35. Display employee names along with their experience level: 
-- 'Senior' (>8 years), 'Mid' (4-8 years), 'Junior' (<4 years). 

-- 36. Display department-wise total salary using expression addition. 
SELECT 
    department,
    SUM(salary + 0) AS total_salary
FROM employees7
GROUP BY department;

-- 37. Display department-wise salary after adding 5% increment
SELECT 
    department,
    SUM(salary * 1.05) AS total_salary_after_increment
FROM employees7
GROUP BY department;

-- 38. Display average salary for employees with experience greater than 5 years in each department. 

-- 39. Display names of employees and the remainder when their salary is divided by 10000.
SELECT 
    name,
    salary % 10000 AS salary_remainder
FROM employees7;

-- 40. Display employees who earn the same salary as another employee. 
SELECT 
    name,
    salary
FROM employees7
WHERE salary IN (
    SELECT salary
    FROM employees7
    GROUP BY salary
    HAVING COUNT(*) > 1
)
ORDER BY salary;

-- 41. Create another table 'interns' with columns: intern_id, name, department, stipend. 

CREATE TABLE interns (
    intern_id INT PRIMARY KEY auto_increment,
    name VARCHAR(50),
    department VARCHAR(50),
    stipend DECIMAL(10,2)
);
 -- 42. Insert 5 records into 'interns' table.
 
 INSERT INTO interns ( name, department, stipend) VALUES
('Amit', 'IT', 15000),
('Neha', 'HR', 12000),
('Ravi', 'Finance', 14000),
('Sneha', 'IT', 16000),
('Karan', 'Marketing', 13000);

 -- 43. Display all employee names and intern names together.
 
 select * from interns;
 
 -- 44. Display all unique department names from both employees and interns.
SELECT name
FROM employees7
UNION ALL
SELECT name
FROM interns;

-- 45. Display top 2 interns with highest stipend and top 2 employees with highest salary together.
select name 
from interns
limit 2;
select name 
from employees7;

-- 46. Display all records from employees where salary is not NULL.

select * from employees7
where salary = 'NOT NULL';

 -- 47. Display employees sorted by experience and then by salary.

-- 48.Display employees where department name contains the letter 'e'. 

select 
name
from employees7
where department like '%E';

-- 49. Display departments where total salary is greater than 100000 and average experience > 5 years.
select
SUM(SALARY)AS total_salary,
AVG(experience)AS avg_experience
from employees7
GROUP BY department
having total_salary>10000
and avg_experience;

SELECT 
    department,
    SUM(salary) AS total_salary,
    AVG(experience) AS avg_experience
FROM employees7
GROUP BY department
HAVING SUM(salary) > 1000
   AND AVG(experience) > 5;

 -- 50. Display department, total salary, and label as 'OverBudget'
 -- if total salary > 200000 else 'WithinBudget' using CASE WHEN.

select
department,
sum(salary) AS total_salary,
CASE
WHEN SUM(salary) > 200000 THEN 'OverBudget'
	ELSE 'WithinBudget'
END AS budget_status
FROM employees7
GROUP BY department;
