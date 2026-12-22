/*
Practice using the CASE Statement

Question:-3
Determine user activity based on the number of watch history records.

Business Rules:
	Highly Active     : More than 12 watches
	Moderately Active : Between 5 and 12 watches
	Less Active       : Less than 5 watches

SQL Concepts Used:
    1. CASE Statement
    2. COUNT
    3. GROUP BY
*/

SELECT 
	user_id,
    COUNT(*) AS total_watches,
    CASE
		WHEN COUNT(duration_watched) > 12 THEN 'Highly Active'
        WHEN COUNT(duration_watched) BETWEEN 5 AND 12 THEN 'Moderately Active'
        ELSE 'Less Active'
	END AS user_active
FROM watch_history
GROUP BY user_id;
