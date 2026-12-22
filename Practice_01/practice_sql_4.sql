/*
Practice using the CASE Statement

Question:-4
Identify content popularity based on watch count.

Business Rules:
	Blockbuster: More than 10 views
	Popular: Between 5 and 10 views
	Less Popular: Less than 5 views

SQL Concepts Used:
    1. CASE Statement
*/

SELECT 
	content_id,
    COUNT(*) AS total_views,
    CASE
		WHEN COUNT(*) > 10 THEN 'Blockbuster'
        WHEN COUNT(*) BETWEEN 5 AND 10 THEN 'Popular'
        ELSE 'Less Popular'
	END AS popularity
FROM watch_history
GROUP BY content_id
ORDER BY total_views DESC;