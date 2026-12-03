SELECT *
FROM employees
LIMIT 5;

SELECT
	emp_no,
	first_name,
	last_name,
	hire_date,
	RANK() OVER(
		ORDER BY hire_date DESC
	)
FROM employees;

-------------------------------------------

SELECT 
	emp_no,
	salary,
	RANK() OVER(
		ORDER BY salary DESC
	) AS salary_rank,
	
	DENSE_RANK() OVER(
		ORDER BY salary DESC
	) AS dense_salary_rank
FROM salaries
ORDER BY salary
LIMIT 10;

---------------------------------------------

SELECT
	emp_no,
	first_name,
	hire_date,
	RANK() OVER(
		ORDER BY hire_date
	) AS Date_Rank
FROM employees;

------------------------------------------------

SELECT
	emp_no,
	first_name,
	hire_date,
	DENSE_RANK() OVER(
		ORDER BY hire_date
	)
FROM employees;

------------------------------------------------

SELECT
	emp_no,
	first_name,
	hire_date,
	ROW_NUMBER() OVER(
		ORDER BY hire_date ASC, first_name ASC
	)
FROM employees;

----------------------------------------------

SELECT 
	emp_no,
	first_name,
	hire_date,
	RANK() OVER(
		ORDER BY hire_date ASC, first_name ASC
	)
FROM employees;

-----------------------------------------------

SELECT
	emp_no,
	salary,
	RANK() OVER(
		ORDER BY salary DESC
	)
FROM salaries;

-----------------------------------------------

SELECT *
FROM salaries;

SELECT 
	s.emp_no,
	d.dept_no,
	s.salary,
	ROW_NUMBER() OVER(
		PARTITION BY dept_no
		ORDER BY salary DESC
	)
FROM salaries AS s
JOIN dept_emp AS d
ON s.emp_no = d.emp_no
WHERE s.to_date = '9999-01-01'
AND d.to_date = '9999-01-01';

----------------------------------------------


SELECT 
	s.emp_no,
	d.dept_no,
	dt.dept_name,
	s.salary,
	RANK() OVER(
		ORDER BY s.salary DESC
	) AS highest_salary
FROM salaries AS s
JOIN dept_emp AS d
ON s.emp_no = d.emp_no
JOIN departments AS dt
ON d.dept_no = dt.dept_no
WHERE s.to_date = '9999-01-01';


-------------------------------------------------


SELECT	
	s.emp_no,
	d.dept_no,
	s.salary,
	DENSE_RANK() OVER(
		ORDER BY s.salary DESC
	)
FROM salaries AS s
JOIN dept_emp AS d
ON s.emp_no = d.emp_no
WHERE s.to_date = '9999-01-01';

------------------------------------------------

SELECT
	de.emp_no,
	de.dept_no,
	s.salary,
	AVG(s.salary) OVER(
		PARTITION BY de.dept_no
	)
FROM dept_emp AS de
JOIN salaries AS s
ON de.emp_no = s.emp_no;

------------------------------------------------

SELECT
	emp_no,
	salary,
	LAG(salary) OVER(
		PARTITION BY emp_no
		ORDER BY from_date
	)
FROM salaries;

------------------------------------------------

SELECT 
	emp_no,
	salary,
	LEAD(salary) OVER(
		PARTITION BY emp_no
		ORDER BY from_date
	) AS next_salary
FROM salaries;

----------------------------------------------

SELECT 
	emp_no,
	salary,
	SUM(salary) OVER(
		PARTITION BY emp_no
	)
FROM salaries;























