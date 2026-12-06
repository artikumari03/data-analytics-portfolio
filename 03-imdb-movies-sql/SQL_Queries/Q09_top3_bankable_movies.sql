-- PRSQL-01 IMDB Movies | Question 9: What are the 3 most bankable movies?
-- Ranked by box office revenue
USE project_movie_database;

SELECT original_title, revenue, budget
FROM movies
ORDER BY revenue DESC
LIMIT 3;
