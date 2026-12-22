/*
Practice using the CASE Statement

Question:-5
Categorize payments as High, Medium, or Low based on total spending per user.

Business Rules:
	High   : More than ₹2500
	Medium : Between ₹1000 and ₹2500
	Low    : Less than ₹1000
    
SQL Concepts Used:
    1. CASE Statement
*/
SELECT 
	user_id,
    SUM(amount) AS total_spent,
    CASE
		WHEN SUM(amount) > 2500 THEN 'High'
        WHEN SUM(amount) BETWEEN 1000 AND 2500 THEN 'Medium'
		ELSE 'Low'
	END AS Spend_category
FROM netflix.payments
WHERE status = 'SUCCESS'
GROUP BY user_id
ORDER BY total_spent DESC;