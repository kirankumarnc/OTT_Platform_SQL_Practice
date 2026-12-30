/*
Practice using the JOINs and Filters. 
SQL Concepts Used:
    1. JOIN
    2. WHERE clause to filter. 
*/
-- Question:-8 - List all users who have never received a recommendation.
SELECT 
	u.user_id,
    u.first_name,
    u.last_name,
    r.recommendation_id
FROM users AS u
LEFT JOIN recommendations AS r
	ON u.user_id = r.user_id
WHERE r.recommendation_id IS NULL;

-- Question:-9 - Retrieve users and their last recommended content along with the recommendation date.
SELECT
	u.user_id,
	MAX(recommended_on) AS last_recommendation_date
FROM users AS u
JOIN recommendations AS r
	ON u.user_id = r.user_id
GROUP BY u.user_id;

-- OR

WITH ranked_recommendations AS (
    SELECT
        u.user_id,
        u.first_name,
        u.last_name,
        r.recommendation_id,
        r.content_id,
        r.recommended_on,
        ROW_NUMBER() OVER (
            PARTITION BY u.user_id
            ORDER BY r.recommended_on DESC
        ) AS rn
    FROM users AS u
    INNER JOIN recommendations AS r
        ON u.user_id = r.user_id
)
SELECT
    user_id,
    first_name,
    last_name,
    recommendation_id,
    content_id,
    recommended_on
FROM ranked_recommendations
WHERE rn = 1;