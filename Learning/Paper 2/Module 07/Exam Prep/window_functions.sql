SELECT
	emp_no,
	first_name,
	last_name,
ROW_NUMBER() OVER(
	ORDER BY emp_no
) AS row_num
FROM employees;

-------------------------------------------

SELECT
	emp_no,
	salary,
	AVG(salary) OVER() AS avg_salary
FROM salaries;

-------------------------------------------


SELECT 	
	emp_no,
	salary,
	MAX(salary) OVER() AS max_salary
FROM salaries;

--------------------------------------------


SELECT
	emp_no,
	salary,
	SUM(salary) OVER() AS total_salary
FROM salaries;

--------------------------------------------

UPDATE salaries
SET salary = FLOOR(RANDOM() * 50000 + 30000)::INT
WHERE emp_no = 10001;

SELECT
	emp_no,
	salary,
	SUM(salary) OVER(
		ORDER BY emp_no
	) AS running_total
FROM salaries
LIMIT 50;

------------------------------------------
	

SELECT 
	emp_no,
	salary,
RANK() OVER(
	ORDER BY salary DESC
	) AS salary_rank
FROM salaries
WHERE to_date = '9999-01-01';


---------------------------------------


SELECT 
	*,
	DENSE_RANK() OVER(
		ORDER BY salary DESC
	) AS salary_rank
FROM salaries
WHERE to_date = '9999-01-01';

-----------------------------------------


SELECT 
	*,
	ROW_NUMBER() OVER(
		ORDER BY salary DESC
	)
FROM salaries
WHERE to_date = '9999-01-01';

----------------------------------------


SELECT
	*,
	ROW_NUMBER() OVER(
		ORDER BY salary DESC
	)
FROM salaries
WHERE to_date = '9999-01-01'
LIMIT 10;
























