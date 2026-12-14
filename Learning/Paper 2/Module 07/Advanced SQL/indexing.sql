SELECT *
FROM employees
WHERE emp_no =499998;

CREATE INDEX inx_employees_emp_no
ON employees(emp_no);

SELECT *
FROM employees
WHERE emp_no = 499998;

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'employees';


DROP INDEX inx_employees_emp_no;

EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE first_name = 'Georgi';


CREATE INDEX idx_employee_first_name
ON employees(first_name);

EXPLAI
