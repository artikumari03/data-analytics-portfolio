-- PRSQL-01 IMDB Movies | Question 10: What is the most awarded average vote since January 1st, 2000?
-- Tie-safe: returns every movie sharing the highest vote_average
USE project_movie_database;

SELECT original_title, vote_average, vote_count, release_date
FROM movies
WHERE release_date >= '2000-01-01'
  AND vote_average = (
      SELECT MAX(vote_average)
      FROM movies
      WHERE release_date >= '2000-01-01'
  )
ORDER BY vote_count DESC;
