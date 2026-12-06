-- PRSQL-01 IMDB Movies | Question 3: Check how many movies are present in IMDB.
USE project_movie_database;

SELECT COUNT(*) AS total_movies
FROM movies;
