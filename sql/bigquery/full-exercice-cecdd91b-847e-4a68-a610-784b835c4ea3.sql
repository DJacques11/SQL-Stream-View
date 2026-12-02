--1
SELECT title,
       genre,
       duration_minutes AS minutes
FROM streamview_simple.content
ORDER BY content_id;

-- 2
SELECT DISTINCT user_country
FROM streamview_simple.views
ORDER BY user_country;

-- 3
SELECT title, content_type, duration_minutes
FROM streamview_simple.content
WHERE content_type = 'movie'
AND duration_minutes > 100
ORDER BY content_id;

-- 4
SELECT title, release_year, genre
FROM streamview_simple.content
ORDER BY release_year DESC, title;

-- 5
SELECT view_id, content_id, watch_date, user_country
FROM streamview_simple.views
ORDER BY view_id
LIMIT 5 OFFSET 5;

-- 6
SELECT content_id,
       UPPER(title) AS tv_title,
       CONCAT(genre, ': ', title ) AS menu_label,
       ROUND(duration_minutes/60, 1) AS hours
FROM streamview_simple.content
ORDER BY content_id;

-- 7
SELECT title,
       duration_minutes,
       CASE
           WHEN duration_minutes < 45 THEN 'short'
           WHEN duration_minutes < 100 THEN 'medium'
           ELSE 'long'
       END AS lenght_group
FROM streamview_simple.content
ORDER BY duration_minutes, title;

-- 8 
SELECT user_country,
       COUNT(*) AS view_count,
       SUM(watch_duration_minutes) AS total_minutes
FROM streamview_simple.views
GROUP BY user_country
HAVING total_minutes > 100
ORDER BY total_minutes DESC, user_country;

-- 9
SELECT v.view_id,
       c.title,
       v.watch_date,
       v.user_country
FROM streamview_simple.views v
-- Join the content table as c, on the same content_id, and keep only the views that match a title
INNER JOIN streamview_simple.content c ON v.content_id = c.content_id 
ORDER BY v.view_id;

-- 10 
SELECT c.content_id,
       c.title,
       v.view_id
FROM streamview_simple.content c
LEFT JOIN streamview_simple.views v ON c.content_id = v.content_id
WHERE v.view_id IS NULL
ORDER BY c.content_id;





