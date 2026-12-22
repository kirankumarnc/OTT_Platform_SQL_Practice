/*
Practice using the CASE Statement

Question:-1
Categorize users based on their total payment amount.

Business Rules:
    Premium : Total payment > ₹500
    Regular : Total payment BETWEEN ₹200 AND ₹500
    Basic   : Total payment < ₹200

SQL Concepts Used:
    1. Aggregate Function - SUM()
    2. GROUP BY
    3. CASE Statement
    4. ORDER BY
*/

SELECT 
	user_id,
    SUM(amount) AS total_amount,
    CASE
		WHEN SUM(amount) < 2000 THEN 'Basic'
        WHEN SUM(amount) BETWEEN 2000 AND 5000 THEN 'Regular'
        ELSE 'Premium'
	END AS category
FROM payments
WHERE status = 'SUCCESS'
GROUP BY user_id
ORDER BY total_amount DESC;