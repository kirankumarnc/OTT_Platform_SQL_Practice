/*
Practice using the JOINs and Filters. 
SQL Concepts Used:
    1. INNER JOIN
    2. WHERE clause to filter. 
*/
-- Question:-2 - Retrieve all payments made by users and their payment dates.
SELECT
	u.user_id,
    u.first_name,
    u.last_name,
    p.payment_id,
    p.amount,
    p.payment_date,
    p.status
FROM users AS u
JOIN payments AS p
	ON u.user_id = p.user_id;

-- Question:-3 - Retrieve all users who have never made a payment.
SELECT
	u.user_id,
    u.first_name,
    u.last_name,
    p.payment_id,
    p.amount,
    p.payment_date,
    p.status
FROM users AS u
LEFT JOIN payments AS p
	ON u.user_id = p.user_id
WHERE p.user_id IS NULL;

-- other way using subquery
SELECT
    u.user_id,
    u.first_name,
    u.last_name
FROM users AS u
WHERE u.user_id NOT IN (
    SELECT p.user_id
    FROM payments AS p
);

