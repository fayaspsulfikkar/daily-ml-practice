CREATE FUNCTION get_total_employees()
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE 
	total INT;
BEGIN 
	SELECT COUNT(*)
	INTO total
	FROM employees;

	RETURN total;
END;
$$;

SELECT get_total_employees();

------------------------------------------------

CREATE OR REPLACE FUNCTION get_employee_salary_FN(
	p_emp_no INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	sal INT;
BEGIN
	SELECT salary
	INTO sal
	FROM salaries
	WHERE emp_no = p_emp_no
	AND to_date = '9999-01-01';

	RETURN sal;
END;
$$;

SELECT get_employee_salary_fn(10001);

----------------------------------------------------

CREATE FUNCTION get_avg_salary()
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	avg_sal INT;
BEGIN 
	SELECT AVG(salary)
	INTO avg_sal
	FROM salaries
	WHERE to_date = '9999-01-01';

	RETURN avg_sal;
END;
$$;

SELECT get_avg_salary();
	
---------------------------------------------------

CREATE FUNCTION get_salary_by_range(
	min_salary INT,
	max_salary INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	total INT;
BEGIN
	SELECT COUNT(emp_no)
	INTO total
	FROM salaries
	WHERE salary BETWEEN min_salary AND max_salary;

	RETURN total;
END;
$$;

SELECT get_salary_by_range(100000,200000);

------------------------------------------------------

SELECT *
FROM departments
LIMIT 5;

SELECT *
FROM dept_emp
LIMIT 5;

CREATE OR REPLACE FUNCTION get_department_employee_count(
	p_dept_no CHAR(4)
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
	emp_count INT;
BEGIN
	SELECT COUNT(emp_no)
	INTO emp_count
	FROM dept_emp
	WHERE dept_no = p_dept_no;

	RETURN emp_count;
END;
$$;

SELECT get_department_employee_count('d001');

---------------------------------------------------------
































	