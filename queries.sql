
WITH avg_r AS (
  SELECT m.movie_id, m.title, AVG(r.rating) AS avg_rating, COUNT(*) AS n
  FROM movies m
  JOIN ratings r ON r.movie_id = m.movie_id
  GROUP BY m.movie_id, m.title
)
SELECT title, avg_rating, n
FROM avg_r
ORDER BY avg_rating DESC, n DESC
LIMIT 1;

WITH avg_by_genre AS (
  SELECT g.name AS genre, AVG(r.rating) AS avg_rating, COUNT(*) AS n
  FROM genres g
  JOIN movie_genres mg ON mg.genre_id = g.genre_id
  JOIN ratings r ON r.movie_id = mg.movie_id
  GROUP BY g.name
)
SELECT genre, avg_rating, n
FROM avg_by_genre
ORDER BY avg_rating DESC, n DESC
LIMIT 5;

SELECT COALESCE(director, 'Unknown') AS director, COUNT(*) AS movie_count
FROM movies
GROUP BY director
ORDER BY movie_count DESC, director ASC
LIMIT 1;

SELECT m.release_year AS year, AVG(r.rating) AS avg_rating, COUNT(*) AS n
FROM movies m
JOIN ratings r ON r.movie_id = m.movie_id
WHERE m.release_year IS NOT NULL
GROUP BY m.release_year
ORDER BY year;
