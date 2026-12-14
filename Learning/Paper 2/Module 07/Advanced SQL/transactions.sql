BEGIN;

SELECT *
FROM employees
WHERE emp_no = 10001
FOR UPDATE;

ROLLBACK;

COMMIT;



---------------------------------------


BEGIN;

SELECT *
FROM salaries
WHERE emp_no = 10001
AND to_date = '9999-01-01';

UPDATE salaries
SET salary = salary + 3000
WHERE emp_no = 10001
AND to_date = '9999-01-01';

SELECT *
FROM salaries
WHERE emp_no = 10001
AND to_date = '9999-01-01';

ROLLBACK;

-----------------------------------------



