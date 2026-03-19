-- CASE STATEMENTS -- 
   -- LIKE IF STATEMENTS -- 
   
   
SELECT first_name , last_name, age ,
CASE
	WHEN age <= 30 THEN 'Young'
END
FROM employee_population;


-- MULTIPLE CASE STATEMENTS -- 

SELECT first_name , last_name, age ,
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'Old'
    WHEN age >= 50 THEN "On Death's Door"
END
FROM employee_population;


-- Pay increase and Bonus 
-- < 50000 = 5%
-- > 70000 = 7%
-- finance = 10% bonus

SELECT first_name , last_name , salary,
CASE
	WHEN salary < 50000 THEN salary * 1.05
	WHEN salary > 50000 THEN salary * 1.07
END AS New_salary
FROM employee_salary;

