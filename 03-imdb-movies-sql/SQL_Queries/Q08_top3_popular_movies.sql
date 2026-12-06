-- PRSQL-01 IMDB Movies | Question 8: What are the 3 most popular movies?
USE project_movie_database;

SELECT original_title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;
