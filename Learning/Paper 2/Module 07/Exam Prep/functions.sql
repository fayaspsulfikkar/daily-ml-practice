CREATE FUNCTION get_customer_name(emp_id INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
	f_name TEXT;
BEGIN
	SELECT first_name || ' ' || last_name
	INTO f_name
	FROM employees
	WHERE emp_no = emp_id;

	RETURN f_name;
END;
$$;


SELECT get_customer_name(10001);

------------------------------------------------

CREATE FUNCTION get_current_salary(emp_id INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	sal INT;
BEGIN
	SELECT salary
	INTO sal
	FROM salaries
	WHERE emp_no = emp_id
	AND to_date = '9999-01-01';

	RETURN sal;
END;
$$;


SELECT get_current_salary(10002);

-------------------------------------------------

SELECT *
FROM employees
LIMIT 5;


CREATE FUNCTION get_department_employee_count(dep_id TEXT)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	dep_count INT;
BEGIN
	SELECT COUNT(emp_no)
	dep_count
	FROM dept_emp
	WHERE dep_no = dep_id
	AND to_date = '9999-01-01';

	RETURN dep_count;
END;
$$;


SELECT get_department_employee_count('d007');


SELECT *
FROM employees
ORDER BY emp_no DESC
LIMIT 5;


SELECT COUNT(*)
FROM salaries;

EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE  first_name = 'Zito';


CREATE INDEX idx_lastName_employees
ON employees(first_name);

DROP INDEX idx_lastName_employees;


EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE  first_name = 'Zito';

--------------------------------------------------


CREATE FUNCTION get_salary_category(emp_id INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
	sal INT;
BEGIN
	SELECT salary
	INTO sal
	FROM salaries
	WHERE emp_no = emp_id
	AND to_date = '9999-01-01';

	IF sal < 40000 THEN
		RETURN 'Low';
	ELSEIF sal BETWEEN 40000 AND 80000 THEN
		RETURN 'Medium';
	ELSE
		RETURN 'High';
	END IF;
END;
$$;

SELECT get_salary_category(10001);

SELECT *
FROM salaries
WHERE emp_no = 10001;



-------------------------------------------

CREATE FUNCTION get_department_average_salary(dep_id CHAR(4))
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
	average NUMERIC;
BEGIN
	SELECT AVG(s.salary)
	INTO average
	FROM salaries AS s
	JOIN employees AS e
		ON e.emp_no = s.emp_no
	JOIN dept_emp AS de
		ON de.emp_no = e.emp_no
	WHERE de.dept_no = dep_id
		AND de.to_date = '9999-01-01'
		AND s.to_date = '9999-01-01';

	RETURN average;
END;
$$;


SELECT get_department_average_salary('d007');


--------------------------------------------------------


CREATE OR REPLACE FUNCTION calculate_salary_increment(
	emp_id INT,
	incre NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
	sal NUMERIC;
BEGIN
	UPDATE salaries
	SET salary = salary + (salary * incre / 100)
	WHERE emp_no = emp_id
	AND to_date = '9999-01-01';

	SELECT salary 
	INTO sal
	FROM salaries
	WHERE emp_no = emp_id
	AND to_date = '9999-01-01';

	RETURN sal;
END;
$$;

SELECT *
FROM salaries
WHERE emp_no = 10002
AND to_date = '9999-01-01';

SELECT calculate_salary_increment(10002,100);


SELECT *
FROM salaries
WHERE emp_no = 10002
AND to_date = '9999-01-01';


---------------------------------------------------------------


CREATE FUNCTION get_employee_details(
	emp_id INT
)
RETURNS 



--------------------------------------------------------------


DROP FUNCTION get_employee(INT);

CREATE OR REPLACE FUNCTION get_employee(emp_id INT)
RETURNS TABLE(
		emp_no INT,
		first_name VARCHAR,
		last_name VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
	RETURN QUERY
	SELECT	
		e.emp_no,
		e.first_name,
		e.last_name
	FROM employees AS e
	WHERE e.emp_no = emp_id;
END;
$$;

SELECT *
FROM get_employee(10001);

-----------------------------------------------

CREATE OR REPLACE FUNCTION add_numbers(
    a INT,
    b INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN a + b;
END;
$$;


SELECT add_numbers(5,10);




























