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
		WHE
)


SELECT *
FROM branches;

SELECT *
FROM appointments;


SELECT 
	s.full_name,
	COUNT(*) AS Appointment_Count
FROM appointments AS a
JOIN staff AS s
ON s.staff_id = a.staff_id
GROUP BY s.staff_id, s.full_name
ORDER BY Appointment_Count;



CREATE PROCEDURE count_emp()
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE NOTICE 'fayas';
END;
$$;


CALL count_emp();


SELECT *
FROM staff;


CREATE PROCEDURE staff_details(staff_id INT)
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE NOTICE 'Fayas';
END;
$$;


CALL staff_details(1002);



CREATE PROCEDURE show_customer(cust_id INT)
LANGUAGE plpgsql
AS $$
BEGIN 
	RAISE NOTICE 'Customer: %' , cust_id;
END;
$$;


CALL show_customer(10);






CREATE PROCEDURE show_total_customers()
LANGUAGE plpgsql
AS $$
DECLARE
	total INT;
BEGIN 
	SELECT COUNT(*)
	INTO total
	FROM customers;
RAISE NOTICE 'Customers Count: %', total;
END;
$$;


CALL show_total_customers();

-----------------------------------


--FUNCTIONS



CREATE FUNCTION calculate_discount(
		price INT,
		discount INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
BEGIN
	RETURN price - price/discount;
END;
$$;

SELECT calculate_discount(1000,10);

------------------


CREATE FUNCTION get_customer_appointments(
	cust_id INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
	DECLARE 
		total INT;
BEGIN
	SELECT COUNT(*)
	INTO total
	FROM appointments
	WHERE customer_id = cust_id;
	
	RETURN total;
END;
$$;

SELECT get_customer_appointments(3);

-------------------



CREATE FUNCTION get_customer_status(
		cust_id INT
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN 
	RETURN 'Customer is Av'

----------------------------------------------------------------

CREATE OR REPLACE FUNCTION print_numbers(
		n INT
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
	result TEXT := '';
BEGIN
	FOR i IN 1..n LOOP
		result := result || i || ' ';
	END LOOP;
	
	RETURN result;
END;
$$;

SELECT print_numbers(5);
	
-------------------


SELECT *
FROM staff;

SELECT
	job_role,
	AVG (monthly_salary) AS average_salary
FROM staff
GROUP BY job_role;

-----------------------------------

SELECT
	full_name,
	job_role,
	monthly_salary,
	AVG(monthly_salary) OVER(
		PARTITION BY job_role
		
	) AS avg_salary
FROM staff
ORDER BY avg_salary DESC, monthly_salary ASC;

-----------------------------------------------

SELECT 
	full_name,
	job_role,
	monthly_salary,
	AVG(monthly_salary) OVER(
	PARTITION BY job_role
	)  AS avg_salary
FROM staff
ORDER BY avg_salary;

-----------------------------

SELECT *
FROM services;

-----------------------------

SELECT
	service_name,
	category,
	price,
	AVG(price) OVER(
		PARTITION BY category
	) AS avg_price
FROM services;
	
-------------------------------

SELECT *
FROM appointment_services;

-------------------------------

























