-- PRSQL-01 IMDB Movies | Question 4: Find these 3 directors: James Cameron ; Luc Besson ; John Woo
USE project_movie_database;

SELECT *
FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');
