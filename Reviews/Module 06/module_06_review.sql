-- Week 5 Review - SQL Fundamentals
-- Reconstructed from Module 6 practical files (not original pgAdmin history).
-- PostgreSQL | Open in pgAdmin and run one exercise at a time.
-- Use a fresh practice database for the database/table setup. Read-only queries use glowup_salon.

-- Check the PostgreSQL version and current date.
SELECT VERSION(), CURRENT_DATE;

-- Create the salon database (run separately, then connect to it).
CREATE DATABASE glowup_salon;

-- Create tables with primary keys and foreign keys.
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(60),
    city VARCHAR(40),
    opened_date DATE
);

CREATE TABLE staff (
    staff_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    branch_id INT REFERENCES branches(branch_id),
    full_name VARCHAR(80),
    job_role VARCHAR(30),
    hired_on DATE,
    monthly_salary INT
);

-- Create a one-to-one relationship between staff and profiles.
CREATE TABLE profiles (
    staff_id INT PRIMARY KEY REFERENCES staff(staff_id),
    experience_years SMALLINT,
    instagram_handle VARCHAR(40),
    bio TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(40),
    last_name VARCHAR(40),
    phone VARCHAR(15),
    email VARCHAR(100),
    joined_date DATE,
    is_member BOOLEAN
);

CREATE TABLE services (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(60),
    category VARCHAR(30),
    price INT,
    duration_minutes SMALLINT
);

CREATE TABLE appointments (
    appointment_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    staff_id INT REFERENCES staff(staff_id),
    appointment_date DATE,
    status VARCHAR(15)
);

-- Create a many-to-many relationship using a composite primary key.
CREATE TABLE appointment_services (
    appointment_id INT REFERENCES appointments(appointment_id),
    service_id INT REFERENCES services(service_id),
    price_charged INT,
    PRIMARY KEY (appointment_id, service_id)
);

-- Add NOT NULL, UNIQUE, CHECK and DEFAULT constraints.
ALTER TABLE branches ALTER COLUMN branch_name SET NOT NULL;
ALTER TABLE customers ADD CONSTRAINT phone_unique UNIQUE (phone);
ALTER TABLE services ADD CONSTRAINT check_price CHECK (price > 0);
ALTER TABLE staff ADD CONSTRAINT check_salary CHECK (monthly_salary > 0);
ALTER TABLE customers ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE customers ALTER COLUMN is_member SET DEFAULT FALSE;
ALTER TABLE appointments ALTER COLUMN status SET DEFAULT 'booked';

-- Add a rating column with a check constraint.
ALTER TABLE appointments ADD COLUMN rating SMALLINT;
ALTER TABLE appointments ADD CONSTRAINT check_rating CHECK (rating BETWEEN 1 AND 5);

-- Populate the tables using the INSERT statements in sql_practicing/crud.
-- Insert branches (example from the original practice file; fresh database only).
INSERT INTO branches (branch_id, branch_name, city, opened_date)
VALUES (1, 'Central Branch', 'Kozhikode', '2020-01-15'),
       (2, 'North Branch', 'Kannur', '2021-03-20');

SELECT * FROM branches;

-- Practise INSERT, UPDATE and DELETE with RETURNING.
-- Use a practice database. Roll back to keep the original data unchanged.
BEGIN;
INSERT INTO customers (first_name, last_name, phone, email)
VALUES ('Meghna', 'Bose', '9876500013', NULL)
RETURNING customer_id, joined_date, is_member;

UPDATE customers
SET email = 'meghna@gmail.com'
WHERE phone = '9876500013'
RETURNING customer_id, first_name, email;

DELETE FROM customers
WHERE phone = '9876500013'
RETURNING *;
ROLLBACK;

-- Display selected columns from customers.
SELECT first_name, last_name, phone
FROM customers;

-- Find services costing more than 1000 with duration up to 90 minutes.
SELECT * FROM services
WHERE price > 1000 AND duration_minutes <= 90;

-- Find staff earning below 30000 from branches 2 and 3.
SELECT * FROM staff
WHERE monthly_salary < 30000 AND branch_id IN (2, 3);

-- Find services not in the Hair category.
SELECT * FROM services WHERE category <> 'Hair';

-- Find managers and services containing 'hair' (case insensitive).
SELECT * FROM staff WHERE job_role LIKE '%Manager%';
SELECT * FROM services WHERE service_name ILIKE '%hair%';

-- Find customers with missing email addresses.
SELECT * FROM customers WHERE email IS NULL;

-- Sort services and display the four most expensive ones.
SELECT * FROM services ORDER BY price DESC, service_name ASC;
SELECT * FROM services ORDER BY price DESC LIMIT 4;

-- Display unique service categories.
SELECT DISTINCT category FROM services ORDER BY category ASC;

-- Find total customers, total salary, average price and min/max prices.
SELECT COUNT(*) FROM customers;
SELECT SUM(monthly_salary) FROM staff;
SELECT AVG(price) AS average_price FROM services;
SELECT MAX(price) AS expensive_price, MIN(price) AS cheapest FROM services;

-- Count services by category and appointments by status.
SELECT category, COUNT(*) FROM services GROUP BY category;
SELECT status, COUNT(*) FROM appointments GROUP BY status;

-- Find categories containing more than one service.
SELECT category, COUNT(*) FROM services
GROUP BY category HAVING COUNT(*) > 1;

-- Find roles with total salary greater than 30000.
SELECT job_role, SUM(monthly_salary) FROM staff
GROUP BY job_role HAVING SUM(monthly_salary) > 30000;

-- Join appointments with customers and staff.
SELECT customers.first_name AS customer,
       staff.full_name AS staff,
       appointments.appointment_date AS booked_date
FROM appointments
JOIN customers ON appointments.customer_id = customers.customer_id
JOIN staff ON appointments.staff_id = staff.staff_id;

-- Find services priced above the average price.
SELECT * FROM services
WHERE price > (SELECT AVG(price) FROM services);
