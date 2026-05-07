CREATE DATABASE IF NOT EXISTS numeric_functions_extended;
USE numeric_functions_extended;

CREATE TABLE numeric_date(
id INT AUTO_INCREMENT PRIMARY KEY,
number1 DECIMAL(10,4),
number2 DECIMAL(10,4)
);

INSERT INTO numeric_date(number1,number2)
VALUES(12.3456,5.6789),
      (-9.8767,3.1416),
      (25.0000,-2.5000),
      (0.3333,10.0000); 
      
select*from numeric_date;
      
      -- FIND ABSOLUTE VALUE(MEANS IF IT IS NEGATIVE IT WILL BECOME POSITIVE)
      
SELECT
      number1,
      ABS(number1)AS absolute_value
      from numeric_date;
      
      -- SIGN OF THE NUMBER(IT MEANS IT WILL SHOW SIGN 1 IS FOR POSITIOVE -1 IS FOR NEGATIVE NUMBER)
      
SELECT
      number1,
      SIGN(number2)AS sign_value
      from numeric_date;
      
      -- MOD AND MODULES
      
SELECT
      number1,number2,
      MOD(number1,number2)AS mod_function,
      number1 % number2 AS mod_operator
      from numeric_date;
      
   -- Truncate (delete)
SELECT
      TRUNCATE(number1,2)AS truncated_to_2_decimals,
      TRUNCATE(number1,0)AS truncated_to_decimal
      from numeric_date;
      
      -- ROUND DECIMAL
      
SELECT
      number1,
      ROUND(number1, 2)AS rounded_two,
      ROUND(number1, 0)AS rounded_integer
      from numeric_date;
      
      -- CEIL FUNCTION
      
SELECT
      number1,
      CEIL(number1)AS celling_value
      from numeric_date;
      
      -- floor function
      
SELECT
      number1,
      FLOOR(number1)AS floor_value
      from numeric_date;
      
      -- POWER AND EXPONENTIALS
      
SELECT
      number1,
      POWER(number1, 2)AS square_value,
      EXP(1)AS exponential_e,
      EXP(number1/10)AS exp_result
      from numeric_date;
    
    
      -- log(NATURAL LOG)  LOG10
      
SELECT
      log(ABS(number1))AS natural_log,
      LOG10(ABS(number1))AS base10_log,
      LN(ABS(number1))AS In_value
      from numeric_date;
      
      -- RADIANS AND DEGREE
      
SELECT
      number1,
      RADIANS(number1)AS radians_value,
      DEGREES(number1)AS degrees_value
      from numeric_date;
      
      -- SIN() COS() TAN()

SELECT
      number1,
      SIN(number1)AS sin_value,
      COS(number1)AS cos_value,
      TAN(number1)AS tan_value
      from numeric_date;
      
      -- ASIAN() ACOS() ATAN()
      
SELECT
      number1,
      ASIN(0.5)AS asin_example,
      ACOS(0.5)AS acos_example,
      ATAN(1)AS atan_example;
   