SELECT
    c.customer_id,
    c.first_name,
    a.appointment_id,
    a.appointment_date,
    a.status
FROM customers c
JOIN appointments a
ON c.customer_id = a.customer_id
LIMIT 10;



SELECT
    s.staff_id,
    s.full_name,
    s.job_role,
    b.branch_name,
    b.city
FROM staff s
JOIN branches b
ON s.branch_id = b.branch_id;


SELECT
    a.appointment_id,
    c.first_name,
    sv.service_name,
    aps.price_charged
FROM appointments a
JOIN customers c
ON a.customer_id = c.customer_id
JOIN appointment_services aps
ON a.appointment_id = aps.appointment_id
JOIN services sv
ON aps.service_id = sv.service_id
LIMIT 20;

WITH avg_salary AS (
		SELECT AVG(price)
		FROM services
)
SELECT *
FROM avg_salary;



WITH avg_price AS (
		SELECT AVG(price) AS average_price
		FROM services
)
SELECT *
FROM services 
WHERE price > (
		SELECT average_price 
		FROM avg_price
);


SELECT *
FROM services;

SELECT *
FROM appointment_services;


WITH high_paying AS (
		SELECT * 
		FROM appointment_services 
		WHERE price_charged > 2500
)
SELECT *
FROM high_paying;


WITH high_salary AS (
    SELECT *
    FROM staff
    WHERE monthly_salary > 30000
)
SELECT *
FROM high_salary;




WITH appointments_count AS (
		SELECT 
			customer_id,
			COUNT(*) AS total_appointments
		FROM appointments
		GROUP BY customer_id
)
SELECT *
FROM appointments_count
ORDER BY total_appointments;


WITH total AS (
		SELECT 
			customer_id,
			COUNT(*) AS count
			FROM appointments
			GROUP BY customer_id
)
SELECT 
	c.customer_id,
	c.first_name,
	t.count
FROM customers c
JOIN total as t
	ON c.customer_id = t.customer_id;



SELECT 
	customer_id,
	COUNT(*) AS total_appointments
FROM appointments
GROUP BY customer_id
ORDER BY total_appointments DESC;


WITH salary_stats AS (
		SELECT job_role, AVG(monthly_salary)
		FROM staff
		GROUP BY job_role
)
SELECT *
FROM salary_stats;

WITH high_salary_staff AS (
		SELECT AVG(monthly_salary) AS avg_salary
		FROM staff 
)
SELECT full_name, job_role, monthly_salary
FROM staff
WHERE monthly_salary > (
			SELECT avg_salary
			FROM high_salary_staff
);


WITH RECURSIVE numbers AS (
    SELECT 1 AS number

    UNION ALL

    SELECT number + 1
    FROM numbers
    WHERE number < 5
)
SELECT *
FROM numbers;



WITH RECURSIVE numbers AS (
		SELECT 1 AS NUMBER

		UNION ALL

		SELECT NUMBER +1
		FROM NUMBERS
		WHERE NUMBER < 5
)
SELECT *
FROM NUMBERS;

SELECT *
FROM staff;


SELECT 
	full_name,
	job_role,
	monthly_salary,
	AVG(monthly_salary) OVER (PARTITION BY job_role) AS avg_salary
FROM staff;


SELECT 
	full_name,
	job_role,
	monthly_salary,
	AVG(monthly_salary) OVER(PARTITION BY job_role) AS avg_salary
FROM staff;


SELECT *
FROM (
SELECT 
	full_name,
	job_role,
	monthly_salary,
	AVG(monthly_salary) OVER(PARTITION BY job_role) AS avg_salary
	FROM staff
	) AS salary_data
WHERE monthly_salary > avg_salary;


SELECT *
FROM services 
LIMIT 5;


SELECT *
FROM services
WHERE price > (
		SELECT AVG(price)
		FROM services
);


SELECT *
FROM customers
LIMIT 5;


SELECT *
FROM customers
WHERE customer_id IN (
		SELECT customer_id
		FROM appointments
);



SELECT *
FROM customers c
WHERE EXISTS (
		SELECT 1
		FROM appointments a
		WHERE c.customer_id = a.customer_id
);



SELECT 
	service_name,
	price
FROM services
WHERE price BETWEEN 500 AND 2000;


SELECT *
FROM customers 
WHERE email IS NULL;



SELECT *
FROM customers c
WHERE NOT EXISTS (
		SELECT customer_id
		FROM appointments a
		WHERE c.customer_id = a.customer_id
);


SELECT 
	customer_id,
	COUNT(customer_id) AS appointment_counts
FROM appointments
GROUP BY customer_id;



SELECT 
	customer_id,
	COUNT(customer_id) AS appointment_count
FROM appointments
GROUP BY (customer_id)
HAVING COUNT(customer_id) >2;


WITH high_price AS (
		SELECT AVG(price) AS avg_price
		FROM services
)
SELECT 
	service_name,
	price
FROM services
WHERE price > (
		SELECT avg_price
		FROM high_price
);


SELECT 
	s1.service_name,
	s1.category,
	s1.price
FROM services AS s1
WHERE s1.price > (
	SELECT AVG(s2.price)
	FROM services AS s2
	WHERE s1.category = s2.category
);


SELECT *
FROM appointments;


SELECT a.customer_id, c.first_name
FROM appointments AS a
JOIN customers AS c
ON a.customer_id = c.customer_id
WHERE first_name = 'Fayas';



SELECT
    c.customer_id,
    c.first_name,
    COUNT(a.appointment_id) AS appointment_count
FROM customers c
LEFT JOIN appointments a
    ON a.customer_id = c.customer_id
GROUP BY c.customer_id , c.first_name
ORDER BY c.customer_id;




























