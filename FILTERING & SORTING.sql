/* FILTERING AND SORTING

WHERE
AND / OR / NOT
BETWEEN
IN
LIKE
ORDER BY
LIMIT
*/

-- ORDER BY --

SELECT * 
FROM employee_population
ORDER BY first_name;  -- defualtly order in ascending order (A-Z)


SELECT * 
FROM employee_population
ORDER BY first_name ASC;  -- manually order in ascending order (A-Z)


SELECT * 
FROM employee_population
ORDER BY first_name DESC;  -- manually order in decending order (Z-A)

SELECT * 
FROM employee_population
ORDER BY gender;  -- ordered by gender 


SELECT * 
FROM employee_population
ORDER BY gender , age DESC; -- gender will stay the same and age will be in decending order


SELECT * 
FROM employee_population
ORDER BY 5 , 4;  -- we can select the columns by position.( NOT RECOMMANDED )


-- LIMIT - shows the limited rows

SELECT * 
FROM employee_population
LIMIT 5;


SELECT * 
FROM employee_population
ORDER BY age DESC
LIMIT 3;

-- (AS) Aliasing - gives a name 

SELECT gender , AVG(age) AS avg_age
FROM employee_population
GROUP BY gender
HAVING avg_age > 40;


SELECT gender , AVG(age) avg_age  -- It still works without (AS)
FROM employee_population
GROUP BY gender
HAVING avg_age > 40;


-- WHERE Clause:

SELECT *
FROM employee_salary
WHERE first_name = 'leslie';


SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM employee_salary
WHERE salary <= 50000;


SELECT *
FROM employee_salary
WHERE occupation = "office Manager";


SELECT *
FROM employee_population
WHERE gender = "female";


SELECT *
FROM employee_population
WHERE gender != "female";  # selects "Male" 


-- AND, OR, NOT -- Logical Operators

SELECT *
FROM employee_population
WHERE birth_date > '1985-01-01'
AND gender = "male";


SELECT *
FROM employee_population
WHERE birth_date > '1985-01-01'
AND NOT gender = "male";


SELECT *
FROM employee_population
WHERE (first_name = 'leslie' AND age = 44) OR age > 55;    # PEMDAS


-- LIKE STATEMENT
-- % and _

-- % - show anything that comes before or after
-- _ - means a specific value


SELECT *
FROM employee_population
WHERE first_name LIKE '%er%';  # %er% - show anything that comes before or after

SELECT *
FROM employee_population
WHERE first_name LIKE 'a%';  # It the shows name that starts with letter 'A'


SELECT *
FROM employee_population
WHERE first_name LIKE 'a__'; # It starts with a letter 'a' that has only two charecters after it.


SELECT *
FROM employee_population
WHERE birth_date LIKE '1989%'; # the only person is Andy..