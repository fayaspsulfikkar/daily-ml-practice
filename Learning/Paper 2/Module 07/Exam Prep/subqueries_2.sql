SELECT *
FROM salaries
WHERE salary > (
		SELECT AVG(salary)
		FROM salaries
);


-------------------------------------------

SELECT *
FROM employees
WHERE emp_no IN (
		SELECT emp_no
		FROM salaries
);

------------------------------------------

SELECT COUNT(*)
FROM employees
WHERE emp_no NOT IN (
		SELECT emp_no
		FROM salaries
);

-----------------------------------------

SELECT COUNT(*)
FROM employees AS e
WHERE EXISTS (
		SELECT 1
		FROM salaries AS s
		WHERE e.emp_no = s.emp_no
);


------------------------------------------

SELECT COUNT(*)
FROM employees AS e
WHERE NOT EXISTS (
		SELECT emp_no
		FROM salaries AS s
		WHERE e.emp_no = s.emp_no
);

--------------------------------------


SELECT COUNT(*)
FROM employees AS e
WHERE emp_no IN (
		SELECT emp_no
		FROM salaries
		WHERE salary IS NOT NULL
);

---------------------------


SELECT 
	s.emp_no,
	e.first_name,
	s.salary
FROM salaries AS s
JOIN employees AS e
ON e.emp_no = s.emp_no
WHERE salary > (
		SELECT AVG(salary)
		FROM salaries
)
ORDER BY salary DESC;


----------------------------


WITH average_salary AS (
		SELECT AVG(salary) AS avg_salary
		FROM salaries
)
SELECT *
FROM salaries
WHERE salary >(
		SELECT avg_salary
		FROM average_salary
);


-----------------------------






















