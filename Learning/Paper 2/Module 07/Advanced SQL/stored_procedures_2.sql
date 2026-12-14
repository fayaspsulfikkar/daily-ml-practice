CREATE PROCEDURE show_total_employees()
LANGUAGE plpgsql
AS $$
DECLARE	
	emp_count INT;
BEGIN
	SELECT COUNT(*)
	INTO emp_count
	FROM employees;

	RAISE NOTICE 'Employees Count: %', emp_count;
END;
$$;

CALL show_total_employees();

-----------------------------------------------------


SELECT *
FROM salaries
LIMIT 5;

CREATE OR REPLACE PROCEDURE get_employee_salary(
	emp_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE 
	sal_details INT;
BEGIN
	SELECT salary
		INTO sal_details
	FROM salaries
	WHERE emp_no = emp_id
	AND to_date = '9999-01-01';

	RAISE NOTICE 'Salary Details: %', sal_details;
END;
$$;

CALL get_employee_salary(10001);

----------------------------------------------------


CREATE PROCEDURE named_check_salary(
	emp_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
	current_sal INT;
BEGIN
	SELECT salary
	INTO current_sal
	FROM salaries
	WHERE emp_no = emp_id 
	AND to_date = '9999-01-01';

	IF current_sal > 100000 THEN
		RAISE NOTICE 'High Salary';
	ELSE 
		RAISE NOTICE 'Normal Salary';
	END IF;
END;
$$;

CALL named_check_salary(10001);


---------------------------------------------------------

SELECT *
FROM salaries
LIMIT 5;

CREATE PROCEDURE increase_salary(
		emp_id INT,
		inc_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN 
		UPDATE salaries
		SET salary = salary + inc_amount
		WHERE emp_no = emp_id
		AND to_date = '9999-01-01';
		
		RAISE NOTICE 'Updated';
END;
$$;


CALL increase_salary(10001,10);

SELECT *
FROM salaries
WHERE emp_no = 10001
AND to_date = '9999-01-01';

-----------------------------------------------------
























