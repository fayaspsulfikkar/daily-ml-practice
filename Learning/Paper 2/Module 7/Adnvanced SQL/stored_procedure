CREATE PROCEDURE test_procedure()
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'Hello PostgreSQL';
END;
$$;


CALL test_procedure();


CREATE PROCEDURE fetch_employees()
LANGUAGE plpgsql
AS $$
BEGIN 

		RAISE NOTICE 'fetching notice';

END;
$$;


CALL fetch_employees();

CREATE PROCEDURE show_employee_count()
LANGUAGE plpgsql
AS $$
BEGIN 
		RAISE NOTICE 'Employee count procedure executed';
END;
$$;

CALL show_employee_count();




CREATE PROCEDURE show_emp_count()
LANGUAGE plpgsql
AS $$
DECLARE 
	emp_count INT;
BEGIN
		SELECT COUNT(*)
		INTO emp_count
		FROM employees;
		
		RAISE NOTICE 'EMPLOYEES COUNT : %' ,emp_count;
END;
$$;


CALL show_emp_count();



SELECT *
FROM salaries
LIMIT 5;



CREATE OR REPLACE PROCEDURE avg_salary()
LANGUAGE plpgsql
AS $$
DECLARE
    average_salary NUMERIC;
BEGIN
    SELECT AVG(salary)
    INTO average_salary
    FROM salaries;

    RAISE NOTICE 'Average Salary: %', average_salary;
END;
$$;

CALL avg_salary();

























