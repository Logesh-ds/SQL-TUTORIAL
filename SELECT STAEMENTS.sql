SELECT * 
FROM mydb.employee_population;


# selecting a specific column
SELECT first_name
FROM employee_population;


SELECT last_name, first_name, gender, age
FROM employee_population;


SELECT first_name, 
last_name,
salary,
salary + 1000
FROM employee_salary;


SELECT first_name, 
last_name,
salary,
(salary + 100) * 10
FROM employee_salary;


# Pemdas (paranthesis,exponent,multipliation,division,addition,subtraction)
#The output - you won't have any duplicates

SELECT department_id
FROM parks_departments;

SELECT DISTINCT department_id
FROM parks_departments;

