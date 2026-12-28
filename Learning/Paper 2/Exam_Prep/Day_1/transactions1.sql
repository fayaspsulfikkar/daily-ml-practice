CREATE OR REPLACE TEMP TABLE practice_staff AS
SELECT * FROM staff;


SELECT * FROM practice_staff;


SELECT
	monthly_salary
FROM practice_staff
WHERE branch_id = 1;


BEGIN;

UPDATE practice_staff
SET monthly_salary =  monthly_salary + 5000
WHERE branch_id = 1;

SELECT monthly_salary
FROM practice_staff
WHERE branch_id = 1;

ROLLBACK;


SELECT monthly_salary
FROM practice_staff
WHERE branch_id = 1;


-------------------------------------------------------------



SELECT
	staff_id,
	branch_id,
	COUNT(staff_id) OVER(
		ORDER BY staff_id
	) AS employee_count,
	AVG(monthly_salary) OVER(
		ORDER BY staff_id
	) AS average_salary,
	SUM(monthly_salary) OVER(
		PARTITION BY branch_id
	) AS total_salary_expenditure
FROM practice_staff;



SELECT
    staff_id,
    branch_id,
    COUNT(*) OVER(
        PARTITION BY branch_id
    ) AS employee_count,
    AVG(monthly_salary) OVER(
        PARTITION BY branch_id
    ) AS average_salary,
    SUM(monthly_salary) OVER(
        PARTITION BY branch_id
    ) AS total_salary_expenditure
FROM practice_staff
ORDER BY branch_id, staff_id;




BEGIN;

UPDATE practice_staff
SET monthly_salary = monthly_salary + monthly_salary * 0.10
WHERE branch_id = 2;

UPDATE practice_staff
SET monthly_salary = monthly_salary + 3000
WHERE branch_id = 3;

SELECT 
	*
FROM practice_staff
WHERE branch_id = 2 OR branch_id = 3;

COMMIT;

ROLLBACK;


SELECT 
	*
FROM practice_staff
WHERE branch_id = 2 OR branch_id = 3;



BEGIN;


SAVEPOINT updating_branch_1;


UPDATE practice_staff
SET monthly_salary = monthly_salary + 2000
WHERE branch_id = 1;


SAVEPOINT updating_branch_2;

UPDATE practice_staff
SET monthly_salary = monthly_salary + 3000
WHERE branch_id = 2;


SAVEPOINT updating_branch_3;

UPDATE practice_staff
SET monthly_salary = monthly_salary + 5000
WHERE branch_id = 3;

SELECT monthly_salary
FROM practice_staff
WHERE branch_id = 3;


ROLLBACK  TO SAVEPOINT updating_branch_3;

SELECT monthly_salary
FROM practice_staff
WHERE branch_id = 3;


COMMIT;


























