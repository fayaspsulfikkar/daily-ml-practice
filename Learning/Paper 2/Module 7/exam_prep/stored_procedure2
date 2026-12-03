CREATE PROCEDURE show_employee_details(
	IN emp_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
	f_name TEXT;
	s_name TEXT;
BEGIN
	SELECT
		first_name,
		last_name
	INTO 
		f_name,
		s_name
	FROM employees
	WHERE emp_id = emp_no;

	RAISE NOTICE 'First Name: %', f_name;
	RAISE NOTICE 'Second Name: %', s_name;
END;
$$;

CALL show_employee_details(10001);

------------------------------------------------------------

CREATE OR REPLACE PROCEDURE show_employees_salary(
	IN emp_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
	sal INT;
BEGIN
	SELECT salary
		INTO sal
		FROM salaries
	WHERE emp_no = emp_no
	AND to_date = '9999-01-01';

	RAISE NOTICE 'Salary : %', sal;
END;
$$;

CALL show_employees_salary(10001);


------------------------------------------------------------------
DROP PROCEDURE show_department(INT);

CREATE PROCEDURE show_department(
	IN emp_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
	dep TEXT;
BEGIN
	SELECT
		d.dept_name
	INTO dep
	FROM departments AS d
	JOIN dept_emp AS de
		ON de.dept_no = d.dept_no
	WHERE de.emp_no = emp_id
	AND to_date = '9999-01-01';

	RAISE NOTICE 'Department: %', dep;
END;
$$;

CALL show_department(10003);


--------------------------------------------------------------

DROP FUNCTION get_total_employees();

CREATE PROCEDURE get_total_employees(
	OUT emp_count INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT COUNT(*)
	INTO emp_count
	FROM employees;
END;
$$;

CALL get_total_employees(NULL);

--------------------------------------------------------------


CREATE PROCEDURE get_highest_salary(
	OUT high_sal INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT MAX(salary)
	INTO high_sal
	FROM salaries;
END;
$$;

CALL get_highest_salary(NULL);
	

--------------------------------------------------------------


CREATE PROCEDURE get_employee_name(
	IN emp_id INT,
	OUT f_name TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT first_name
	INTO f_name
	FROM employees
	WHERE emp_no = emp_id;
END;
$$;

CALL get_employee_name(10005,NULL);

----------------------------------------------------------

CREATE PROCEDURE calculate_increment(
	INOUT salary INT
)
LANGUAGE plpgsql
AS $$
BEGIN 
	salary := salary + (salary * 0.10);
END;
$$;


CALL calculate_increment(50000);

------------------------------------------------------------

CREATE PROCEDURE calculate_tax(
	INOUT salary INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	salary := salary + (salary * 0.05);
END;
$$;

CALL calculate_tax(1000);


-----------------------------------------------------------


CREATE PROCEDURE store_high_salary_employees()
LANGUAGE plpgsql
AS $$
BEGIN
	CREATE TEMP TABLE temp_high_salary AS
	SELECT
		emp_no,
		salary
	FROM salaries
	WHERE to_date = '9999-01-01'
	AND salary > 100000;
END;
$$;


CALL store_high_salary_employees();

SELECT * 
FROM 
temp_high_salary;

------------------------------------------------------------


CREATE PROCEDURE store_recent_employees()
LANGUAGE plpgsql
AS $$
BEGIN
	CREATE TEMP TABLE temp_recent_employees AS
	SELECT 
		emp_no,
		first_name,
		last_name,
		hire_date
	FROM employees
	WHERE hire_date > '1995-12-31';
END;
$$;

CALL store_recent_employees();

SELECT *
FROM temp_recent_employees
ORDER BY hire_date;
	
-------------------------------------------------

DROP PROCEDURE IF EXISTS store_department_salary();

CREATE PROCEDURE store_department_salary()
LANGUAGE plpgsql
AS $$
BEGIN

    CREATE TEMP TABLE IF NOT EXISTS temp_dept_salary AS
    SELECT
        de.dept_no,
        AVG(s.salary) AS avg_salary
    FROM salaries AS s
    JOIN dept_emp AS de
        ON de.emp_no = s.emp_no
    WHERE s.to_date = '9999-01-01'
      AND de.to_date = '9999-01-01'
    GROUP BY de.dept_no;

    TRUNCATE TABLE temp_dept_salary;

    INSERT INTO temp_dept_salary
    SELECT
        de.dept_no,
        AVG(s.salary)
    FROM salaries AS s
    JOIN dept_emp AS de
        ON de.emp_no = s.emp_no
    WHERE s.to_date = '9999-01-01'
      AND de.to_date = '9999-01-01'
    GROUP BY de.dept_no;

END;
$$;


CALL store_department_salary();

SELECT *
FROM temp_dept_salary;

--------------------------------------------------
























