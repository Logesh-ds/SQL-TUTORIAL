/*
-- JOINS -- 

🔑 What is a Join?
A join in SQL is a way to combine rows from two or more tables
based on a related column between them.


📘 Why Use Joins?
- Databases often store data in separate tables (e.g., Customers, Orders).
- Joins let you query across those tables to answer questions like:
“Which customers placed which orders?”


Types of Joins 

- INNER JOIN  → Only matching rows (common data in both tables).
- LEFT JOIN   → All rows from the left table + matches from the right.
- RIGHT JOIN  → All rows from the right table + matches from the left.
- FULL JOIN   → All rows from both tables, matched where possible.
- CROSS JOIN  → Every possible combination of rows.
- SELF JOIN   → A table joined to itself.

*/

SELECT *
FROM employee_population;


SELECT *
FROM employee_salary;


-- INNER JOIN --

SELECT *
FROM employee_population
INNER JOIN employee_salary
	ON employee_population.employee_id = employee_salary.employee_id;


SELECT emp_pop.employee_id ,age ,occupation
FROM employee_population AS emp_pop
INNER JOIN employee_salary AS emp_sal
	ON emp_pop.employee_id = emp_sal.employee_id;


-- OUTER JOINS -- 
-- LEFT JOIN -- 

SELECT *
FROM employee_population AS emp_pop
LEFT OUTER JOIN employee_salary AS emp_sal
	ON emp_pop.employee_id = emp_sal.employee_id;


-- RIGHT JOIN (OR) RIGHT OUTER JOIN -- 


SELECT *
FROM employee_population AS emp_pop
RIGHT OUTER JOIN employee_salary AS emp_sal
	ON emp_pop.employee_id = emp_sal.employee_id;


-- SELF JOIN -- 


SELECT *
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
	ON emp1.employee_id = emp2.employee_id;


-- MULTIPLE TABLES TOGETHER -- 

SELECT * 
FROM employee_population as emp_pop
INNER JOIN employee_salary as emp_sal
	ON emp_pop.employee_id = emp_sal.employee_id
INNER JOIN parks_departments as pd
	ON emp_sal.dept_id = pd.department_id;
