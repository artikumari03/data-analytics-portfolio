-- PRSQL-01 IMDB Movies | Question 11: Which movie(s) were directed by Brenda Chapman?
USE project_movie_database;

SELECT m.original_title
FROM movies m
JOIN directors d ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';
