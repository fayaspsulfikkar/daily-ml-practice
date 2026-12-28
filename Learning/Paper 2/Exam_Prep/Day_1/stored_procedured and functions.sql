CREATE TEMP TABLE practice_prices AS
SELECT service_id, price FROM services


SELECT *
FROM practice_prices;


SELECT 
	SUM(price_charged)
FROM appointment_services AS ap
JOIN appointments AS a
	ON a.appointment_id = ap.appointment_id
WHERE a.customer_id = 1
AND a.status = 'completed';



CREATE OR REPLACE FUNCTION pg_temp.day3_spend(p_customer_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
	RETURN (
			SELECT 
				SUM(price_charged)
			FROM appointment_services AS ap
			JOIN appointments AS a
				ON a.appointment_id = ap.appointment_id
			WHERE a.customer_id = p_customer_id
			AND a.status = 'completed'
	);
END;
$$;


SELECT pg_temp.day3_spend(5);



SELECT pg_temp.day3_spend(1);
SELECT pg_temp.day3_spend(10);
SELECT pg_temp.day3_spend(9999);

DROP FUNCTION pg_temp.day3_spend(INT);


CREATE OR REPLACE FUNCTION pg_temp.day3_spend(p_customer_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
	IF NOT EXISTS (
		SELECT 1
		FROM customers
		WHERE customer_id = p_customer_id
	) THEN
		RETURN NULL;
	END IF;

	RETURN (
		SELECT COALESCE(SUM(ap.price_charged), 0)
		FROM appointment_services AS ap
		JOIN appointments AS a
			ON a.appointment_id = ap.appointment_id
		WHERE a.customer_id = p_customer_id
		AND a.status = 'completed'
	);
END;
$$;


SELECT pg_temp.day3_spend(1);
SELECT pg_temp.day3_spend(10);
SELECT pg_temp.day3_spend(9999);

	

--------------------------------------------------------------------------


SELECT * FROM practice_prices;


UPDATE practice_prices
SET price = 550
WHERE service_id = 1;



CREATE OR REPLACE PROCEDURE pg_temp.day3_price(
		p_service_id INT,
		p_new_price NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
	IF p_new_price > 0 THEN
		UPDATE practice_prices
		SET price = p_new_price
		WHERE service_id = p_service_id;
	END IF;
END;
$$;

CALL pg_temp.day3_price(1, 550);
CALL pg_temp.day3_price(9999, 800);
CALL pg_temp.day3_price(1, -500);


SELECT * FROM practice_prices
WHERE service_id = 1;

















