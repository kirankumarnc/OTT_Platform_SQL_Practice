/*
Practice using the JOINs and Filters. 
SQL Concepts Used:
    1. INNER JOIN
    2. WHERE clause to filter. 
*/
-- Question:-4 - Retrieve all content that has never been watched.
SELECT 
	c.content_id,
    c.title,
    c.content_type,
    wh.history_id,
    wh.watched_on
FROM content  AS c
LEFT JOIN watch_history AS wh
	ON c.content_id = wh.content_id
WHERE wh.content_id IS NULL;

-- Question:-5 - Retrieve all movies along with their genres.
SELECT
	c.content_id,
    c.title,
    c.content_type,
    cg.genre_id,
    g.name AS genre_name
FROM content AS c
JOIN content_genres AS cg
    ON c.content_id = cg.content_id
JOIN genres AS g
    ON cg.genre_id = g.genre_id
WHERE c.content_type = 'Movie';

-- Question:-6 - Retrieve users and the content recommended to them.
SELECT
	u.user_id,
    u.first_name,
    u.last_name,
    r.recommendation_id,
    r.content_id,
    c.title,
    c.content_type
FROM users AS u
JOIN recommendations AS r
	ON u.user_id = r.user_id
JOIN content AS c
	ON r.content_id = c.content_id;
    
-- Question:-7 - Find users who have been recommended movies but have never watched them.
SELECT
	r.recommendation_id,
    r.user_id,
    c.content_id,
    c.title,
    c.content_type,
    wh.history_id,
    wh.duration_watched
FROM recommendations AS r
JOIN content AS c
	ON r.content_id = c.content_id
LEFT JOIN watch_history AS wh
	ON r.user_id = wh.user_id AND r.content_id = wh.content_id
WHERE c.content_type = 'Movie'
	AND wh.content_id IS NULL;

