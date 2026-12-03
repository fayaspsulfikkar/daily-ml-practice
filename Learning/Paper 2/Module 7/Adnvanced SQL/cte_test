WITH avg_salary AS (
	SELECT AVG(salary) AS average_salary
	FROM salaries
)
SELECT
	emp_no,
	salary
FROM salaries
WHERE salary > (
		SELECT average_salary
		FROM avg_salary
);

WITH avg_salary AS (
	SELECT AVG(salary) AS average_salary
	FROM salaries
)
SELECT 
	emp_no,
	salary
FROM salaries
WHERE salary > (
	SELECT average_salary
	FROM avg_salary
);


SELECT COUNT(*)
FROM salaries;

SELECT *
FROM employees
LIMIT 5;


WITH gender_count AS (
	SELECT
		gender,
		COUNT(emp_no) AS emp_count
	FROM employees
	GROUP BY gender
)
SELECT 
	gender,
	emp_count
FROM gender_count
ORDER BY emp_count;


WITH gender_count AS (
	SELECT 
		gender,
		COUNT(emp_no) AS emp_count
	FROM employees
	GROUP BY gender
)
SELECT 
	gender,
	emp_count
FROM gender_count
ORDER BY gender_count DESC;

----------------------------------------------------

SELECT *
FROM salaries
LIMIT 5;

WITH avg_salary as (
	SELECT
		AVG(salary) AS average_salary
	FROM salaries
)
SELECT 
	emp_no,
	salary
FROM salaries
WHERE salary > (
	SELECT average_salary
	FROM avg_salary
);

---------------------------------------------------


WITH salary_count AS (
	SELECT 
		emp_no,
		COUNT(salary) AS sal_count
	FROM salaries
	GROUP BY emp_no
	HAVING COUNT(salary) > 3
)
SELECT 
	emp_no,
	sal_count
FROM salary_count
ORDER BY sal_count DESC;

--------------------------------------------------
























