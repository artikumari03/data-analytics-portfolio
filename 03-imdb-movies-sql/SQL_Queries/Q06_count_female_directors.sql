-- PRSQL-01 IMDB Movies | Question 6: Count female directors.
-- Gender encoding: 0/2 = Male, 1 = Female
USE project_movie_database;

SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 1;
