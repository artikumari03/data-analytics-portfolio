-- PRSQL-01 IMDB Movies | Question 12: Which director made the most movies?
-- Tie-safe: returns every director sharing the highest movie count
USE project_movie_database;

SELECT d.id, d.name, COUNT(m.id) AS movie_count
FROM directors d
JOIN movies m ON d.id = m.director_id
GROUP BY d.id, d.name
HAVING COUNT(m.id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM movies
        GROUP BY director_id
    ) AS director_counts
)
ORDER BY d.name ASC;
