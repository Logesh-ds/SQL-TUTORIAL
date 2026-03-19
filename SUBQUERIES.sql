-- SUBQUERIES --

SELECT *
FROM employee_population
WHERE employee_id IN 
					(SELECT employee_id
                    FROM employee_salary
                    WHERE dept_id = 1)
;


SELECT first_name , salary ,
(SELECT AVG(salary)
FROM employee_salary)
FROM employee_salary;


SELECT AVG(max_age)
FROM
(SELECT gender,
AVG(age) AS avg_age,
MIN(age) AS min_age,
MAX(age) AS max_age,
COUNT(age)
FROM employee_population
GROUP BY gender) AS agg_table;
