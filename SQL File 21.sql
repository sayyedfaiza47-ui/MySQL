create database if not exists string_function_extended;
use string_function_extended;

-- create a base table for testing string function
create table sample_texts(
id int auto_increment primary key,
text_value varchar(100)
);

insert into sample_texts (text_value) values
('MYSQL String Functions  '),
('hello world'),
('DATA ANALYSTS'),
('database management system '),
('openAI GPT models'),
('MYSQL workbench practice');

select * from sample_texts;

-- extract first 5 characters

select text_value, LEFT(text_value,5) AS first_five_chars
from sample_texts;

select text_value, RIGHT(text_value,5) AS last_six_chars
from sample_texts;

-- using locate
select text_value,LOCATE('sql',text_value) AS position_SQL
from sample_texts;

-- using insert()
select text_value,INSTR(text_value,'data') AS position_data
from sample_texts;

select text_value,POSITION('AI' IN text_value) AS position_AI
from sample_texts;

select text_value,REVERSE(text_value) AS reversed_TEXT
from sample_texts;

-- left pad string to lenght 25 with '*'

select text_value,LPAD(text_value,25,'*') AS left_padded
from sample_texts;

select text_value,RPAD(text_value,30,'*') AS right_padded
from sample_texts;

select
text_value,
LTRIM(text_value) AS left_trimed,
RTRIM(text_value) AS right_trimed
from sample_texts;

select
text_value,
CHAR_LENGTH(text_value) AS character_count,
LENGTH(text_value) AS byte_lenght
from sample_texts;

select text_value,REPEAT(text_value,2) AS repeated_twice
from sample_texts;

select CONCAT('MYSQL', SPACE(5),'database') AS spaced_string;

-- field() returns the position of the string in the list
select FIELD('DATA','MYSQL','DATA','ANALYSTS') AS position_of_data;

-- find_in_set() searches a string within a comma separted list
select FIND_IN_SET('GPT','SQL,DATA,GPT,MODEL,MYSQL') AS FIND_RESULT;


select ELT(3,'first','second','third','fourth') AS third_value;

-- example binart 5=0101 (poisition 1 and 3)

select MAKE_SET(5,'a','b','c','d') AS selected_values;

-- sytnax insert(orignial,position,length_to_replace,new_text)

select insert('MYSQL databse',7,8,'workbench') AS modified_text;

select CONCAT_WS('-','2025','11','22') AS foramatted_date;

select
substring_index('www.mysql.com','.',1) AS before_first_dot,
substring_index('www.mysql.com','.',2) AS after_last_dot;

select QUOTE('hello "world" and it\ sql') AS quoted_text;

select CONVERT('123' using utf8mb4) AS converted_utf8;

-- cast string to integar
select CAST('456' AS SIGNED) + 44 AS numeric_addition;
