-- PRSQL-01 IMDB Movies | Question 13: Which director is the most bankable?
USE project_movie_database;

SELECT d.id, d.name, SUM(m.revenue) AS total_revenue, SUM(m.budget) AS total_budget
FROM directors d
JOIN movies m ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;
