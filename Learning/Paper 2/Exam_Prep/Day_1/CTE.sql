SELECT *
FROM staff;


SELECT *
FROM appointments;


SELECT
	a.staff_id,
	s.full_name,
	COUNT(*) FILTER (WHERE a.status = 'completed')
FROM appointments AS a
LEFT JOIN staff AS s
	ON a.staff_id = s.staff_id
GROUP BY a.staff_id, s.full_name
ORDER BY a.staff_id;


SELECT 
	s.staff_id,
	s.full_name,
	s.branch_id,
	COUNT(a.appointment_id)  AS appointment_count
FROM staff AS s
LEFT JOIN appointments AS a
	ON a.staff_id = s.staff_id
	AND a.status = 'completed'
GROUP BY s.staff_id, s.full_name
ORDER BY s.branch_id , s.staff_id;


-------------------------------------------------------


SELECT *
FROM staff;


SELECT AVG(monthly_salary)
FROM staff;


SELECT *
FROM staff
WHERE monthly_salary > (
		SELECT AVG(monthly_salary)
		FROM staff
);


SELECT 
	full_name,
	staff_id,
	branch_id,
	monthly_salary,
	(SELECT AVG(monthly_salary)
	FROM staff) AS overall_avg
FROM staff
WHERE monthly_salary > (
		SELECT AVG(monthly_salary)
		FROM staff
);


SELECT s.*,
    (SELECT AVG(s2.monthly_salary)
     FROM staff AS s2
     WHERE s.branch_id = s2.branch_id) AS branch_avg
FROM staff AS s
WHERE s.monthly_salary > (
	SELECT
		AVG(monthly_salary) AS branch_avg
		FROM staff AS s2
		WHERE s.branch_id = s2.branch_id
);


--------------------------------------------------------



SELECT 
	customer_id,
	first_name
FROM customers
WHERE customer_id NOT IN (
	SELECT customer_id 
	FROM appointments
	WHERE status = 'completed'
);


------------------------------------------------------


SELECT c.customer_id,
		(SELECT SUM(price_charged)
		FROM appointment_services) AS total_spend
FROM customers AS c
LEFT JOIN appointments AS a
	ON a.customer_id = c.customer_id
JOIN appointment_services AS aps
	ON aps.appointment_id = a.appointment_id
WHERE a.status = 'completed'
GROUP BY c.customer_id;



WITH average_salary AS (
		SELECT AVG(monthly_salary)
		FROM staff
)
SELECT *
FROM average_salary;


WITH average_salary AS (
		SELECT 
			branch_id,
			AVG(monthly_salary) AS avg_salary
		FROM staff
		GROUP BY branch_id
)
SELECT *
FROM average_salary
WHERE avg_salary > 30000;




WITH average_salary AS (
		SELECT 
			branch_id,
			AVG(monthly_salary) AS avg_salary
		FROM staff
		GROUP BY branch_id
)
SELECT 
	s.staff_id,
	s.branch_id,
	s.monthly_salary,
	avg_salary
FROM staff AS s
JOIN average_salary AS a
	ON s.branch_id = a.branch_id
WHERE s.monthly_salary > a.avg_salary;





















