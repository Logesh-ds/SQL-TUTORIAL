-- GROUP BY       - groups rows for aggregation
-- HAVING         - filters aggregated results


-- GROUP BY -- 

SELECT gender , AVG(age) 
FROM employee_population
GROUP BY gender;
 
 
SELECT gender , AVG(age), MAX(age), MIN(age) , COUNT(age)  
FROM employee_population
GROUP BY gender;


-- HAVING --

SELECT gender , AVG(age) 
FROM employee_population
GROUP BY gender
HAVING AVG(age);


SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000;
