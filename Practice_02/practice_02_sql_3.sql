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


