-- WINDOW FUNCTIONS --
   
/* A Window Function performs a calculation across a set of rows 
   related to the current row without collapsing rows.
       
	GROUP BY → reduces rows
	Window Function → keeps all rows
       
categorized into 3 major groups:


1.Ranking Functions.
2.Value (Analytic) Functions.
3.Aggregate functions       

/*
-- RANKING WINDOW FUNCTIONS -- 

OVER()           - Makes it a window function
PARTITION BY()   - Like GROUP BY but does not collapse rows
ROW_NUMBER()	 - Assigns a unique sequential number to each row within a partition.
RANK()	         - Assigns a rank to rows with gaps when there are ties.
DENSE_RANK()	 - Assigns a rank without gaps when there are ties.
NTILE(n)	     - Divides rows into n equal groups (buckets).
PERCENT_RANK()	 - Returns the relative rank of a row between 0 and 1.
CUME_DIST()	     - Returns the cumulative distribution value (percentage of rows ≤ current row).
       
   */


SELECT gender , 
AVG(salary) OVER()             -- OVER() → Makes it a window function
FROM employee_population ep   
JOIN employee_salary es
	ON ep.employee_id = es.employee_id;



SELECT gender , 
AVG(salary) OVER(PARTITION BY gender)    -- PARTITION BY → Like GROUP BY but does not collapse rows
FROM employee_population ep
JOIN employee_salary es
	ON ep.employee_id = es.employee_id;



SELECT ep.first_name,
ep.last_name,
gender ,
AVG(salary) OVER(PARTITION BY gender)
FROM employee_population ep
JOIN employee_salary es
	ON ep.employee_id = es.employee_id;    
    

SELECT ep.first_name, 
ep.last_name, 
gender,
SUM(salary) OVER(PARTITION BY gender)
FROM employee_population ep
JOIN employee_salary es
	ON ep.employee_id = es.employee_id;


SELECT ep.first_name, 
ep.last_name, 
gender ,
salary, 
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC)
FROM employee_population ep
JOIN employee_salary es
	ON ep.employee_id = es.employee_id;
    
    
    
/*
-- VALUE WINDOW FUNCTIONS -- 

Used to access values from other rows relative to the current row.

LAG()	        - Returns a value from a previous row.
LEAD()	        - Returns a value from a following row.
FIRST_VALUE()	- Returns the first value in the window.
LAST_VALUE()	- Returns the last value in the window.
NTH_VALUE(n)	- Returns the nth value in the window.

*/

    