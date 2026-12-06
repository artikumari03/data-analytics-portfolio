-- PRSQL-01 IMDB Movies | Question 7: Find the name of the 10th first women directors.
USE project_movie_database;

SELECT name
FROM directors
WHERE gender = 1
ORDER BY id ASC
LIMIT 1 OFFSET 9;
