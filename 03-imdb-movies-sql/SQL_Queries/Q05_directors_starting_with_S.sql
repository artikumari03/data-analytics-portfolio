-- PRSQL-01 IMDB Movies | Question 5: Find all directors with name starting with S.
USE project_movie_database;

SELECT *
FROM directors
WHERE name LIKE 'S%';
