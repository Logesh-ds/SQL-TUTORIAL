-- String Functions --

SELECT length('skyfall');


SELECT first_name , LENGTH(first_name)
FROM employee_population
ORDER BY 2;


SELECT UPPER('sky');
SELECT LOWER('SKY');


SELECT first_name , UPPER(first_name)
FROM employee_population;


SELECT first_name , LOWER(first_name)
FROM employee_population;

-- TRIM - remove whitespaces

SELECT  TRIM('      		SKY 		     ');
SELECT LTRIM('      		SKY	    	 	 ');
SELECT RTRIM('    		  	SKY 	    	 ');


SELECT first_name ,
LEFT(first_name , 4),         -- only 4 charectors in LEFT will be shown
RIGHT(first_name , 4),        -- only 4 charectors in RIGHT will be shown
SUBSTRING(first_name , 3,2),  -- like slicing ::
birth_date,
SUBSTRING(birth_date , 1 , 4) AS birth_day,
SUBSTRING(birth_date , 6 , 2) AS birth_month,
SUBSTRING(birth_date , 9 , 2) AS birth_year
FROM employee_population;


SELECT first_name ,
REPLACE(first_name , 'e', 'x')   -- Replace the values
FROM employee_population;


SELECT LOCATE('x', 'Alexander');  -- find the position of the letter 


SELECT first_name ,
LOCATE('A', first_name)
FROM employee_population;


SELECT first_name , last_name,
CONCAT(first_name , '  ' , last_name)
FROM employee_population;
