SELECT *
FROM salaries;

SELECT
	emp_no,
	salary,
	ROW_NUMBER() OVER(
		ORDER BY salary DESC
	)AS salary_rank
FROM salaries
WHERE to_date = '9999-01-01';

---------------------------------------

SELECT 
	s.emp_no,
	s.salary,
	e.first_name,
	e.gender,
	ROW_NUMBER() OVER(
		ORDER BY s.salary DESC, s.emp_no ASC
	) AS salary_position
FROM salaries AS s
JOIN employees as e
ON e.emp_no = s.emp_no
WHERE to_date = '9999-01-01';

-------------------------------------------------

SELECT
	s.emp_no,
	e.first_name,
	s.salary,
	RANK() OVER(
		ORDER BY salary DESC
	) AS highest_salary
FROM salaries AS s
JOIN employees AS e
ON e.emp_no = s.emp_no
WHERE to_date = '9999-01-01'
ORDER BY highest_salary
LIMIT 20;

-------------------------------------------------

WITH ranked_employees AS(
		SELECT 
			e.emp_no,
			e.first_name,
			s.salary,
		DENSE_RANK() OVER(
			ORDER BY s.salary DESC
		) AS salary_rank
		FROM employees AS e
	JOIN salaries AS s
		ON e.emp_no = s.emp_no
	WHERE s.to_date = '9999-01-01'
)	

SELECT *
FROM ranked_employees
WHERE salary_rank <= 3
ORDER BY salary_rank ASC;

-------------------------------------------------































