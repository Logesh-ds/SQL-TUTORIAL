/*
-- UNION --

- Unions allows you to combine rows of data from separate table or from the same table
- combine one SELECT statement with another SELECT statement

*/
SELECT *
FROM employee_population;


SELECT *
FROM employee_salary;


SELECT age , gender
FROM employee_population
UNION
SELECT first_name , last_name
FROM employee_salary;


SELECT first_name , last_name
FROM employee_population
UNION ALL
SELECT first_name , last_name
FROM employee_salary;


SELECT first_name , last_name , 'Old Man' as lebel
FROM employee_population
WHERE age > 40 AND gender = 'male'
UNION
SELECT first_name , last_name , 'Old Lady' as lebel
FROM employee_population
WHERE age > 40 AND gender = 'female'
UNION
SELECT first_name , last_name , 'Highly Paid Employee' as lebel
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name ,last_name;

