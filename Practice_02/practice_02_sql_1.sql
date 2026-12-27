/*
Practice using the JOINs and Filters.

Question:-1
Retrieve all users along with their subscription plan names.
    
SQL Concepts Used:
    1. INNER JOIN
    2. WHERE clause to filter. 
*/
SELECT 
	u.user_id,
    u.first_name,
    u.last_name,
    us.subscription_id,
    us.status,
    sp.plan_id,
    sp.name AS plan_name,
    sp.price,
    sp.max_screens,
    sp.quality
FROM users AS u
JOIN user_subscriptions AS us
	ON u.user_id = us.user_id
JOIN subscription_plans AS sp
	ON us.plan_id = sp.plan_id
WHERE us.status = 'ACTIVE';