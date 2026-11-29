use joins;

SELECT TOP 10 * FROM movies;

SELECT TOP 10 * FROM movie_credits;

SELECT TOP 10 * FROM movie_ratings;

SELECT DISTINCT movie_id as rating
FROM movie_ratings;

SELECT m.title, r.rating
FROM movies m
INNER JOIN movie_ratings r ON m.id = r.movie_id;
SELECT DISTINCT m.title, m.budget
FROM movies m
INNER JOIN movie_ratings r ON m.id = r.movie_id;

SELECT DISTINCT m.id, m.title
FROM movies m
INNER JOIN movie_credits c ON m.id = c.movie_id;

SELECT m.id, m.title, r.rating
FROM movies m
LEFT JOIN movie_ratings r ON m.id = r.movie_id;
SELECT m.id, m.title
FROM movies m
LEFT JOIN movie_ratings r ON m.id = r.movie_id
WHERE r.movie_id IS NULL;

SELECT m.title, AVG(r.rating) AS avg_rating
FROM movies m
LEFT JOIN movie_ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title;
SELECT m.id AS movies_movie_id,
r.movie_id AS ratings_movie_id
FROM movies m
FULL OUTER JOIN (SELECT DISTINCT movie_id FROM movie_ratings )r
ON m.id = r.movie_id;

SELECT m.id, 'In Movies only' AS status
FROM movies m
LEFT JOIN (SELECT DISTINCT movie_id FROM movie_ratings) r ON m.id = r.movie_id
WHERE r.movie_id IS NULL
UNION ALL
SELECT r.movie_id, 'In Ratings only'
FROM (SELECT DISTINCT movie_id FROM movie_ratings) r
LEFT JOIN movies m ON m.id = r.movie_id
WHERE m.id IS NULL;

SELECT id FROM movies
UNION
SELECT movie_id FROM movie_ratings;

SELECT id FROM movies
UNION ALL
SELECT movie_id FROM movie_ratings;
SELECT m.id, m.title, COUNT(DISTINCT r.user_id) AS users_count
FROM movies m
INNER JOIN movie_ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;

SELECT m.id, m.title, AVG(r.rating) AS avg_rating
FROM movies m
INNER JOIN movie_ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM movie_ratings);

SELECT DISTINCT m.id, m.title
FROM movies m
INNER JOIN movie_credits c ON m.id = c.movie_id
LEFT JOIN movie_ratings r ON m.id = r.movie_id
WHERE r.movie_id IS NULL;