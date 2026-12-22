/*
Practice using the CASE Statement

Question:-2
Classify subscription plans based on price.

Business Rules:
    High   : Subscription plan > ₹500
    Medium : Subscription plan BETWEEN ₹200 AND ₹499
    Low    : Subscription plan < ₹200

SQL Concepts Used:
    1. CASE Statement
*/

SELECT 
	price,
    name, 
    CASE 
		WHEN price > 500 THEN 'High'
        WHEN price BETWEEN 200 AND 500 THEN 'Medium'
        ELSE 'Low'
	END AS plans_classification
FROM subscription_plans;