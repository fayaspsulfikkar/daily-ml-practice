SELECT * 
FROM services AS s
WHERE price > (
		SELECT AVG(price)
		FROM services
		WHERE category = s.category
);

-----------------------------------



SELECT *
FROM services
WHERE (category = 'Hair' OR category = 'Skin');

----------------------------------


SELECT *
FROM services
WHERE category IN ('Hair', 'Skin');


----------------------------------
SELECT *
FROM customers;


SELECT 
	customer_id,
	COUNT(*) AS total_appointment
FROM appointments
GROUP BY customer_id
HAVING COUNT(*) > 1;





















