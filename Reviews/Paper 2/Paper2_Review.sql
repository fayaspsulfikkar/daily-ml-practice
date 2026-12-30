-- Paper 2 - 30/12/2026
-- GlowUp Salon - Run in a new Query Tool tab.

-- 01. Create t_departments and t_employees as temporary tables with constraints. Insert records.

CREATE TEMP TABLE t_departments(
	department_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	department_name	VARCHAR(50) UNIQUE NOT NULL,
	loc	VARCHAR(100)
);

CREATE TEMP TABLE t_employees(
	employee_id	INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	employee_name VARCHAR(100) NOT NULL,
	email VARCHAR(100) UNIQUE,
	age INT	CHECK (age > 18),
	salary	NUMERIC(10,2) CHECK (salary > 0),
	department_id INT REFERENCES t_departments(department_id),
	joining_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO t_departments (department_name, loc)
VALUES
    ('IT', 'Kochi'),
    ('HR', 'Bangalore'),
    ('Finance', 'Chennai')
RETURNING *;

INSERT INTO t_employees
    (employee_name, email, age, salary, department_id)
VALUES
    ('Fayas', 'fayas@example.com', 24, 45000, 1),
    ('Rahul', 'rahul@example.com', 26, 35000, 2),
    ('Arjun', 'arjun@example.com', 25, 28000, 1),
    ('Anjali', 'anjali@example.com', 28, 55000, 3),
    ('Test User', 'test@example.com', 22, 20000, 2)
RETURNING *;

-------------------------------------------------------


SELECT *
FROM t_employees
WHERE salary > 30000;

-------------------------------------------------------


UPDATE t_employees
SET salary = salary * 1.10
WHERE department_id = 1
RETURNING *;

-------------------------------------------------------


DELETE FROM t_employees
WHERE email = 'test@example.com'
RETURNING *;

SELECT * FROM t_employees
ORDER BY employee_id;

-------------------------------------------------------


SELECT 
	s.staff_id,
	s.full_name,
	s.branch_id,
	COUNT(a.appointment_id) AS completed_appointments
FROM staff AS s
LEFT JOIN appointments AS a
	ON a.staff_id = s.staff_id
	AND a.status = 'completed'
GROUP BY 
	s.staff_id,
	s.full_name,
	s.branch_id
ORDER BY
	s.branch_id ASC,
	s.staff_id ASC;

-------------------------------------------------------


SELECT 
	s.staff_id,
	s.full_name,
	s.branch_id,
	COUNT(a.appointment_id) AS completed_appointments,
	CASE
		WHEN COUNT(a.appointment_id) >= 20 THEN 'High'
		WHEN COUNT(a.appointment_id) >= 10 THEN 'Medium'
		ELSE 'Low'
	END AS performance_category
FROM staff AS s
LEFT JOIN appointments AS a
	ON a.staff_id = s.staff_id
	AND a.status = 'completed'
GROUP BY 
	s.staff_id,
	s.full_name,
	s.branch_id
HAVING COUNT(a.appointment_id) >= 5
ORDER BY completed_appointments DESC;

-------------------------------------------------------
 
SELECT 
	s.staff_id,
	s.full_name,
	s.branch_id,
	s.monthly_salary
FROM staff as s
WHERE s.monthly_salary > (
	SELECT AVG(s1.monthly_salary)
	FROM staff as s1
	WHERE s.branch_id = s1.branch_id
);

-------------------------------------------------------


WITH average_salary AS(
		SELECT AVG(monthly_salary) AS avg_salary
		FROM staff
)
SELECT 
	staff_id,
	full_name,
	branch_id,
	monthly_salary
FROM staff
WHERE monthly_salary > (
		SELECT avg_salary 
		FROM average_salary
);

-------------------------------------------------------


SELECT
	*,
	ROW_NUMBER() OVER(
		PARTITION BY branch_id
		ORDER BY monthly_salary, staff_id
	)
FROM staff;

-------------------------------------------------------



SELECT 
	*,
	RANK() OVER(
		PARTITION BY branch_id
		ORDER BY monthly_salary
	)
FROM staff;

-------------------------------------------------------
