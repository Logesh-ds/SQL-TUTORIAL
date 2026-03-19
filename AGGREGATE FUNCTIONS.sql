/*

AGGREGATE FUCNTIONS

SUM()     	   - Returns the total of values within the window.
AVG()	       - Returns the average value within the window.
COUNT()	       - Counts rows within the window.
MIN()	       - Returns the minimum value in the window.
MAX()	       - Returns the maximum value in the window.
GROUP_CONCAT   - combines vlaues in a single string
VARIANCE()/ 
VAR_POP()/     - Calculates variance over the window.
VAR_SAMP()	
STDDEV()/
STDDEV_POP()/  - Calculates standard deviation over the window.
STDDEV_SAMP()	
BIT_AND() 	   - Performs bitwise AND aggregation over the window.
BIT_OR() 	   - Performs bitwise OR aggregation over the window.

*/


-- COUNT() 

SELECT COUNT(*)
FROM employee_population;


SELECT COUNT(employee_id) AS count_of_emp_id
FROM employee_population;


SELECT count(occupation) 
from employee_salary
WHERE occupation LIKE '%manager%';


-- MAX()

SELECT MAX(salary) AS maximum
FROM employee_salary;


-- MIN()

SELECT MIN(salary) AS minimum
FROM employee_salary;


-- AVG()

SELECT AVG(salary) AS average
FROM employee_salary;


-- SUM()

SELECT SUM(salary) AS sum_of_salary
FROM employee_salary;


-- CONCAT()

SELECT CONCAT(first_name,'  ', last_name) AS fullname
FROM employee_salary;
