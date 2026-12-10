-- Week 6 Review - Advanced SQL
-- Reconstructed from Module 7 exam_prep and Adnvanced SQL practical files.
-- PostgreSQL | Run each exercise separately in pgAdmin.
-- Salon questions use glowup_salon; employee questions use the existing
-- employees, salaries, dept_emp and departments practice tables.
-- No original review execution results were available.

-- Find services with price greater than average price (scalar subquery).
SELECT * FROM services
WHERE price > (SELECT AVG(price) FROM services);

-- Find services priced above their own category's average (correlated subquery).
SELECT s1.service_name, s1.category, s1.price
FROM services AS s1
WHERE s1.price > (
    SELECT AVG(s2.price) FROM services AS s2
    WHERE s2.category = s1.category
);

-- Find customers who have appointments using IN and EXISTS.
SELECT * FROM customers
WHERE customer_id IN (SELECT customer_id FROM appointments);

SELECT * FROM customers AS c
WHERE EXISTS (
    SELECT 1 FROM appointments AS a WHERE a.customer_id = c.customer_id
);

-- Find customers without appointments.
SELECT * FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM appointments AS a WHERE a.customer_id = c.customer_id
);

-- Find customers who booked more than one appointment.
SELECT customer_id, COUNT(*) AS total_appointment
FROM appointments GROUP BY customer_id HAVING COUNT(*) > 1;

-- Find each customer's appointment count, including zero appointments.
SELECT c.customer_id, c.first_name, COUNT(a.appointment_id) AS appointment_count
FROM customers AS c
LEFT JOIN appointments AS a ON a.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY c.customer_id;

-- Find services priced above average using a CTE.
WITH avg_price AS (
    SELECT AVG(price) AS average_price FROM services
)
SELECT * FROM services
WHERE price > (SELECT average_price FROM avg_price);

-- Generate numbers from 1 to 5 using a recursive CTE.
WITH RECURSIVE numbers AS (
    SELECT 1 AS number
    UNION ALL
    SELECT number + 1 FROM numbers WHERE number < 5
)
SELECT * FROM numbers;

-- Create a procedure to display the total number of customers.
CREATE OR REPLACE PROCEDURE show_total_customers()
LANGUAGE plpgsql
AS $$
DECLARE
    total INT;
BEGIN
    SELECT COUNT(*) INTO total FROM customers;
    RAISE NOTICE 'Customers Count: %', total;
END;
$$;
CALL show_total_customers();

-- Create a procedure with an IN and an OUT parameter (employee database).
CREATE OR REPLACE PROCEDURE get_employee_name(IN emp_id INT, OUT f_name TEXT)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT first_name INTO f_name FROM employees WHERE emp_no = emp_id;
END;
$$;
CALL get_employee_name(10005, NULL);

-- Create a procedure with an INOUT parameter to calculate a 10% increment.
CREATE OR REPLACE PROCEDURE calculate_increment(INOUT salary INT)
LANGUAGE plpgsql
AS $$
BEGIN
    salary := salary + (salary * 0.10);
END;
$$;
CALL calculate_increment(50000);

-- Create a function returning the number of appointments for a customer.
CREATE OR REPLACE FUNCTION get_customer_appointments(cust_id INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    total INT;
BEGIN
    SELECT COUNT(*) INTO total FROM appointments WHERE customer_id = cust_id;
    RETURN total;
END;
$$;
SELECT get_customer_appointments(3);

-- Create a function that prints numbers using a loop.
CREATE OR REPLACE FUNCTION print_numbers(n INT)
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

-- Display every staff member along with the average salary for their role.
SELECT full_name, job_role, monthly_salary,
       AVG(monthly_salary) OVER (PARTITION BY job_role) AS avg_salary
FROM staff;

-- Display every service along with the average price of its category.
SELECT service_name, category, price,
       AVG(price) OVER (PARTITION BY category) AS avg_price
FROM services;

-- Compare ROW_NUMBER, RANK and DENSE_RANK (employee database).
SELECT emp_no, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC, emp_no ASC) AS salary_position,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM salaries WHERE to_date = '9999-01-01';

-- Find employees in the top three distinct current salary ranks.
WITH ranked_employees AS (
    SELECT e.emp_no, e.first_name, s.salary,
           DENSE_RANK() OVER (ORDER BY s.salary DESC) AS salary_rank
    FROM employees AS e
    JOIN salaries AS s ON e.emp_no = s.emp_no
    WHERE s.to_date = '9999-01-01'
)
SELECT * FROM ranked_employees
WHERE salary_rank <= 3 ORDER BY salary_rank ASC;

-- Find previous and next salary for every employee.
SELECT emp_no, salary,
       LAG(salary) OVER (PARTITION BY emp_no ORDER BY from_date) AS previous_salary,
       LEAD(salary) OVER (PARTITION BY emp_no ORDER BY from_date) AS next_salary
FROM salaries;

-- Calculate running total of salary ordered by employee number.
SELECT emp_no, salary,
       SUM(salary) OVER (ORDER BY emp_no, from_date ROWS UNBOUNDED PRECEDING) AS running_total
FROM salaries ORDER BY emp_no, from_date LIMIT 50;

-- Lock an employee row and release the lock using ROLLBACK.
BEGIN;
SELECT * FROM employees WHERE emp_no = 10001 FOR UPDATE;
ROLLBACK;

-- Update the current salary and roll back the change.
BEGIN;
SELECT * FROM salaries WHERE emp_no = 10001 AND to_date = '9999-01-01';
UPDATE salaries SET salary = salary + 3000
WHERE emp_no = 10001 AND to_date = '9999-01-01';
SELECT * FROM salaries WHERE emp_no = 10001 AND to_date = '9999-01-01';
ROLLBACK;

-- Compare execution plans before and after creating an index.
-- Run only on the practice employee database; use a dedicated index name.
EXPLAIN ANALYZE SELECT * FROM employees WHERE first_name = 'Georgi';
CREATE INDEX idx_review_week6_first_name ON employees(first_name);
EXPLAIN ANALYZE SELECT * FROM employees WHERE first_name = 'Georgi';
SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'employees';
DROP INDEX idx_review_week6_first_name;
