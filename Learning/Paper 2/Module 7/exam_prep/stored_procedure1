SELECT *
FROM services;


CREATE PROCEDURE add_new_customer(
		IN ser_name TEXT,
		IN cate TEXT,
		IN amount INT,
		IN duration INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	INSERT INTO services (service_name, category, price, duration_minutes)
	VALUES
	(ser_name, cate, amount, duration);
END;
$$;

CALL add_new_customer('Hair Color','Grooming',599,10);

SELECT *
FROM services;

---------------------------------------------------