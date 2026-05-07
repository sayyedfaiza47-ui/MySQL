CREATE DATABASE IF NOT EXISTS string_practice_lab;
USE string_practice_lab; 
Create Table employee_detail(
id INT AUTO_INCREMENT PRIMARY KEY,
 emp_name VARCHAR(50),
 department VARCHAR(50),
city VARCHAR(50)
);
INSERT INTO employee_detail(emp_name,department,city)
VALUES('Saniya','BCA','pune'),
      ('Faiza','MCA','Delhi'),
      ('Arshin','BA','Agra'),
      ('Khatija','BCS','Mumbai'),
      ('Razina','BCOM','Pune');
     select*from employee_detail;
      
      -- 4  Retrieve all employee names combined with their department in a single column, separated by a hyphen.
      SELECT 
      emp_name,
      CONCAT('emp_name','-','department')AS combined_column
      from employee_detail;
      
      -- Q5: Display each employee’s name prefixed with the text “Employee: ” before their name.
SELECT
    emp_name,
    CONCAT('Employee: ', emp_name) AS before_name
FROM employee_detail;

-- 6 : For every record, display the name in uppercase form and the department in lowercase form.
SELECT
emp_name,
UPPER(emp_name)AS upper_case,
LOWER(department)AS lower_case
from employee_detail;

-- 7  Display the total number of characters present in each employee’s name.
SELECT 
emp_name,
LENGTH(emp_name)AS total_characters
from employee_detail;

-- 8  Extract and display only the first three characters of each employee’s department name.
SELECT emp_name,LEFT(department,3)AS first_three_character
from employee_detail;

-- 9 Remove any extra spaces at the beginning or end of an employee name 
-- and display the cleaned version.
SELECT
TRIM('   emp_name   ')AS trimmed
from employee_detail;

-- 10  Replace the word “Manager” with “Lead” wherever it appears in the department name.
SELECT
department,
REPLACE('BCA','BCA','LEAD')AS replaced_text
from employee_detail;

-- 11 For all employee names, display only the first five characters and the last five characters in separate columns.
SELECT emp_name,LEFT(emp_name,5)AS first_five,
emp_name,RIGHT(emp_name,5)AS last_five
from employee_detail;

-- 12 Find the position of the substring “Tech” within each department name.
 SELECT
    department,
    INSTR(department, 'Tech') AS tech_position
FROM employee_detail;

-- 13 Display all department names reversed from their original order.
SELECT emp_name,REVERSE(emp_name)AS reversed_name
from employee_detail;

-- 14  For each employee name, align it to the right by padding it with ‘#’ symbols up to a total length of 25 characters.
SELECT
emp_name,
RPAD(emp_name,'25','*')AS total_length
from employee_detail;

-- 15 For every city name, add extra spaces on the right until the total length becomes 20 characters.
SELECT
city,
RPAD(city,'20',' ')AS space_extra
from employee_detail;

-- 16 Display both the character count and byte length of each department name.
SELECT
department,
CHAR_LENGTH(department)AS character_count,
LENGTH(department)AS byte_count
from employee_detail;

-- 17 For each city name, show the text repeated twice in the same output column.
SELECT city,REPEAT(city,2)AS repeated_text
from employee_detail;

-- 18 Combine the words “Welcome” and “Team” with a gap of 4 spaces in between them.
SELECT
CONCAT('Welcome','    ','Team')AS combined_text
from employee_detail;

  -- 19 Identify the position of the word “HR” in the following list: (‘Admin’, ‘Finance’, ‘HR’, ‘Tech’, ‘Sales’).
  SELECT FIND_IN_SET('HR','Admin,Finance,HR,Tech,Sales');
  
  -- 20 From a comma-separated string of department names like 
-- “Admin,Finance,Tech,HR,Sales”, find the index position where “Tech” appears.
SELECT FIND_IN_SET('TECH','Admin,Finance,Tech,HR,Sales');