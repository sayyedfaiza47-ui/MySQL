 -- step 1: CREATE DATABASE
 
 CREATE DATABASE company_db;
 USE company_db;
 
 -- step 2: CREATE DATABASE
 
 CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2)
    );
    DESCRIBE employees;
  
  
  -- step 3: INSERT VALUES INTO TABLE
  
  INSERT INTO employees(first_name,last_name,department,salary)
  VALUES('faiza','sayyed','bca',450000.00),
  ('saniya','shaikh','bsc',550000.00),
  ('arsheen','shaikh','bba',66000.00),
  ('razina','shaikh','bcom',10000.00),
  ('khatija','shah','mcom',70000.00);
  SELECT *FROM employees;
  
  -- step 4: ADD COLUMN INTO TABLE
  
  ALTER TABLE employees
  ADD COLUMN email VARCHAR(100);
  
  DESCRIBE employees;
  SELECT *FROM employees;
   
  UPDATE employees SET email = 'faiza.com' WHERE employee_id = 1;
  UPDATE employees SET email = 'saniya.com' WHERE employee_id = 2;
  UPDATE employees SET email = 'arsheen.com' WHERE employee_id = 3;
  UPDATE employees SET email = 'razina.com' WHERE employee_id = 4;
  UPDATE employees SET email = 'khatija.com' WHERE employee_id = 5;
    SELECT *FROM employees;
    
    ALTER TABLE employees
    ADD COLUMN year_of_experience INT AFTER last_name;
    
    DESCRIBE employees;
    SELECT * FROM employees;
    
    UPDATE employees SET years_of_experince = 5 WHERE employee_id = 1;
	UPDATE employees SET years_of_experince = 5 WHERE employee_id = 2;
    UPDATE employees SET years_of_experince = 5 WHERE employee_id = 3;
	UPDATE employees SET years_of_experince = 5 WHERE employee_id = 4;
    UPDATE employees SET years_of_experince = 5 WHERE employee_id = 5;
    
    SELECT * FROM employees;
    
    -- step 5: ADD NEW ROW INTO TABLE
    
    
    INSERT INTO employees (first_name,last_name,department,salary,email)
    VALUES ('faiza','sayyed','bca',45000.00,'faiza.com');
    
    SELECT * FROM employees;
    
    -- default value
    ALTER TABLE employees
    ADD COLUMN hire_date DATE DEFAULT '2024-01-01';
    
    SELECT * FROM employees;
    
    INSERT INTO employees (first_name,last_name,departement,salary,email,hire_date)
    VALUES ('faiza','sayyed','bca',45000.00,'faiza.com','2024-06-15');
    SELECT * FROM employees;
    
    -- RENAME A COLUMN
    ALTER TABLE employees
    CHANGE COLUMN department dept_name varchar(50);
    
    DESCRIBE employees;
    SELECT  * FROM employees;
    
    -- CHANGE DATA TYPE
    ALTER TABLE employees
    MODIFY COLUMN year_of_experience DECIMAL(4,1);
    
    DESCRIBE employees;
    SELECT * FROM employees;
    
    -- UPDATE MULTIPLE ROWS TOGETHER
    SET SQL_SAFE_UPDATES = 1;
    UPDATE employees
    SET year_of_experience = year_of_experience + 1
    WHERE dept_name = 'BCA';
    
    SET SQL_SAFE_UPDATES = 1;
    
    SELECT * FROM employees;
    
    SET SQL_SAFE_UPDATES = 1;
    -- DELETE A ROW 
    DELETE FROM employees
    where employee_id = 5;
    
    select * from employees;
    
    -- SORT DATA
    SELECT * FROM employees
    ORDER BY salary DESC;
    
    -- COUNT TOTAL EMPLOYEES
    SELECT COUNT(*) AS total_employees FROM employees;
    
    select * from EMPLOYEES;
    -- USE BASIC AGGREGATE FUNCTIONS
    SELECT
    department,
    COUNT(*) AS total_staff,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary
    FROM employees
    GROUP BY department;
    
    SELECT * FROM employees;
    
    -- ADD CONSTRAINTS (UNIQUE OR NOT NULL)
   
    SELECT * FROM employees; 
    ALTER TABLE employees
    ADD CONSTRAINT  unique_email UNIQUE (email);
    
    DESCRIBE employees;
    
    
    COMMIT;
    
    
    


