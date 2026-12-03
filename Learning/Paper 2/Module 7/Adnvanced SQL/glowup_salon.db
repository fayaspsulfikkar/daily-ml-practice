-- ==========================================
-- GLOWUP SALON DATABASE
-- ==========================================

-- 1. BRANCHES

CREATE TABLE IF NOT EXISTS branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(60) NOT NULL,
    city VARCHAR(40),
    opened_date DATE
);


-- 2. STAFF

CREATE TABLE IF NOT EXISTS staff (
    staff_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id),
    full_name VARCHAR(80) NOT NULL,
    job_role VARCHAR(30) NOT NULL,
    hired_on DATE NOT NULL,
    monthly_salary INTEGER NOT NULL CHECK (monthly_salary > 0)
);


-- 3. PROFILES

CREATE TABLE IF NOT EXISTS profiles (
    staff_id INTEGER PRIMARY KEY REFERENCES staff(staff_id),
    experience_years SMALLINT CHECK (experience_years >= 0),
    instagram_handle VARCHAR(40) UNIQUE,
    bio TEXT
);


-- 4. CUSTOMERS

CREATE TABLE IF NOT EXISTS customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_member BOOLEAN DEFAULT FALSE
);


-- 5. SERVICES

CREATE TABLE IF NOT EXISTS services (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(60) NOT NULL UNIQUE,
    category VARCHAR(30) NOT NULL,
    price INTEGER NOT NULL CHECK (price > 0),
    duration_minutes SMALLINT NOT NULL CHECK (duration_minutes > 0)
);


-- 6. APPOINTMENTS

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    staff_id INTEGER REFERENCES staff(staff_id),
    appointment_date DATE NOT NULL,
    status VARCHAR(15) NOT NULL DEFAULT 'booked'
        CHECK (status IN ('booked', 'completed', 'cancelled')),
    rating SMALLINT CHECK (rating BETWEEN 1 AND 5)
);


-- 7. APPOINTMENT SERVICES

CREATE TABLE IF NOT EXISTS appointment_services (
    appointment_id INTEGER REFERENCES appointments(appointment_id),
    service_id INTEGER REFERENCES services(service_id),
    price_charged INTEGER NOT NULL CHECK (price_charged >= 0),
    PRIMARY KEY (appointment_id, service_id)
);


-- ==========================================
-- INSERT BRANCHES
-- ==========================================

INSERT INTO branches (branch_name, city, opened_date)
VALUES
('GlowUp Central', 'Kozhikode', '2020-01-15'),
('GlowUp Downtown', 'Kochi', '2021-05-20'),
('GlowUp Premium', 'Bangalore', '2022-03-10'),
('GlowUp Studio', 'Calicut', '2023-08-12'),
('GlowUp Elite', 'Trivandrum', '2024-02-01');


-- ==========================================
-- INSERT STAFF (30 EMPLOYEES)
-- ==========================================

INSERT INTO staff
(branch_id, full_name, job_role, hired_on, monthly_salary)

SELECT
    ((n - 1) % 5) + 1,

    'Employee ' || n,

    CASE
        WHEN n % 5 = 0 THEN 'Manager'
        WHEN n % 5 = 1 THEN 'Hair Stylist'
        WHEN n % 5 = 2 THEN 'Beautician'
        WHEN n % 5 = 3 THEN 'Makeup Artist'
        ELSE 'Receptionist'
    END,

    CURRENT_DATE - (n * 30),

    15000 + (n * 1000)

FROM generate_series(1, 30) AS n;


-- ==========================================
-- INSERT STAFF PROFILES
-- ==========================================

INSERT INTO profiles
(staff_id, experience_years, instagram_handle, bio)

SELECT
    staff_id,
    (staff_id % 12) + 1,
    'glowup_staff_' || staff_id,
    'Experienced salon professional specializing in beauty services.'

FROM staff;


-- ==========================================
-- INSERT CUSTOMERS (500)
-- ==========================================

INSERT INTO customers
(first_name, last_name, phone, email, joined_date, is_member)

SELECT
    (ARRAY[
        'Arun', 'Rahul', 'Fayas', 'Akhil', 'Nikhil',
        'Anjali', 'Sneha', 'Meera', 'Neha', 'Aiswarya',
        'Adil', 'Rohit', 'Vishnu', 'Amal', 'Riya'
    ])[((n - 1) % 15) + 1],

    'Customer' || n,

    '9' || LPAD(n::TEXT, 9, '0'),

    'customer' || n || '@example.com',

    CURRENT_DATE - ((n * 2) % 700),

    n % 3 = 0

FROM generate_series(1, 500) AS n;


-- ==========================================
-- INSERT SERVICES (20)
-- ==========================================

INSERT INTO services
(service_name, category, price, duration_minutes)

VALUES
('Haircut', 'Hair', 500, 30),
('Hair Coloring', 'Hair', 2500, 120),
('Hair Spa', 'Hair', 1500, 60),
('Hair Smoothening', 'Hair', 4000, 180),
('Hair Straightening', 'Hair', 3500, 150),

('Facial', 'Skin', 1200, 60),
('Gold Facial', 'Skin', 2000, 75),
('Clean Up', 'Skin', 800, 45),
('Skin Polishing', 'Skin', 1800, 90),

('Manicure', 'Nails', 700, 45),
('Pedicure', 'Nails', 900, 50),
('Nail Art', 'Nails', 1200, 60),

('Bridal Makeup', 'Makeup', 10000, 180),
('Party Makeup', 'Makeup', 4000, 90),
('Engagement Makeup', 'Makeup', 6000, 120),

('Beard Styling', 'Grooming', 300, 20),
('Shaving', 'Grooming', 200, 15),
('Head Massage', 'Grooming', 600, 30),

('Full Body Waxing', 'Waxing', 2500, 120),
('Eyebrow Threading', 'Threading', 100, 10);


-- ==========================================
-- INSERT APPOINTMENTS (1000)
-- ==========================================

INSERT INTO appointments
(customer_id, staff_id, appointment_date, status, rating)

SELECT

    ((n - 1) % 500) + 1,

    CASE
        WHEN n % 10 = 0 THEN NULL
        ELSE ((n - 1) % 30) + 1
    END,

    CURRENT_DATE - (n % 365),

    CASE
        WHEN n % 10 = 0 THEN 'cancelled'
        WHEN n % 7 = 0 THEN 'booked'
        ELSE 'completed'
    END,

    CASE
        WHEN n % 10 != 0 AND n % 7 != 0
        THEN (n % 5) + 1
        ELSE NULL
    END

FROM generate_series(1, 1000) AS n;


-- ==========================================
-- INSERT APPOINTMENT SERVICES
-- 3 SERVICES PER APPOINTMENT
-- ==========================================

INSERT INTO appointment_services
(appointment_id, service_id, price_charged)

SELECT
    a.appointment_id,

    ((a.appointment_id + s.n - 2) % 20) + 1,

    sv.price

FROM appointments a

CROSS JOIN generate_series(1, 3) AS s(n)

JOIN services sv
ON sv.service_id = ((a.appointment_id + s.n - 2) % 20) + 1;


-- ==========================================
-- DATABASE POPULATION COMPLETED
-- ==========================================


-- CHECK RECORD COUNTS

SELECT 'branches' AS table_name, COUNT(*) FROM branches
UNION ALL
SELECT 'staff', COUNT(*) FROM staff
UNION ALL
SELECT 'profiles', COUNT(*) FROM profiles
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'services', COUNT(*) FROM services
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL
SELECT 'appointment_services', COUNT(*) FROM appointment_services;