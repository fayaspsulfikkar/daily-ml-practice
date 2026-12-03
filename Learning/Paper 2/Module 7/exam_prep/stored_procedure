CREATE OR REPLACE PROCEDURE get_employee()
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT *
	FROM employees
	LIMIT 5;
END;
$$;

CALL get_employee();

-----------------------------------------

DROP PROCEDURE get_employee();

CREATE OR REPLACE PROCEDURE count_employee(
	OUT total INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT COUNT(*)
	INTO total
	FROM employees;
END;
$$;

CALL count_employee(NULL);

----------------------------------------

CREATE PROCEDURE show_employees_name(
	IN emp_id INT,
	OUT emp_name TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT first_name
	INTO emp_name
	FROM employees
	WHERE emp_no = emp_id;
END;
$$;


CALL show_employees_name(10005,NULL);

----------------------------------------

CREATE PROCEDURE get_salary(
		INOUT para INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	SELECT salary
	INTO para
	FROM salaries
	WHERE emp_no = para;
END;
$$;

CALL get_salary(10004);

------------------------------------------

CREATE OR REPLACE PROCEDURE salary_to_zero(
		INOUT emp_salary INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	UPDATE salaries
		SET salary = 0
	WHERE emp_salary = emp_no;

	SELECT salary
		INTO emp_salary
		FROM salaries 
	WHERE emp_salary = emp_no;
	
END;
$$;

CALL salary_to_zero(10001);

---------------------------------------------


CREATE PROCEDURE temp_table_top_5()
LANGUAGE plpgsql
AS $$
BEGIN
	CREATE TEMP TABLE temp_top_5 AS
	SELECT *
	FROM salaries
	ORDER BY salary DESC
	LIMIT 5;
END;
$$;

CALL temp_table_top_5();

SELECT *
FROM temp_top_5;

---------------------------------------------





























