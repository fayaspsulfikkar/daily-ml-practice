CREATE TEMP TABLE practice_staff AS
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





























