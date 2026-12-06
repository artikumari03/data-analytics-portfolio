-- =====================================================================
-- Project Code : PRSQL-01
-- Project Title: IMDB Movies (SQL)
-- Database     : project_movie_database
-- RDBMS / Tool : MySQL / MySQL Workbench
-- Submitted By : Arti
-- Date         : December 2, 2026
-- =====================================================================

USE project_movie_database;

-- ---------------------------------------------------------------------
-- Question 1: Can you get all data about movies?
-- Result: 47 rows
-- ---------------------------------------------------------------------
SELECT *
FROM movies;

-- ---------------------------------------------------------------------
-- Question 2: How do you get all data about directors?
-- Result: 2,349 rows
-- ---------------------------------------------------------------------
SELECT *
FROM directors;

-- ---------------------------------------------------------------------
-- Question 3: Check how many movies are present in IMDB.
-- Result: 47
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS total_movies
FROM movies;

-- ---------------------------------------------------------------------
-- Question 4: Find these 3 directors: James Cameron ; Luc Besson ; John Woo.
-- Result: 3 rows
-- ---------------------------------------------------------------------
SELECT *
FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- ---------------------------------------------------------------------
-- Question 5: Find all directors with name starting with S.
-- Result: 173 rows
-- ---------------------------------------------------------------------
SELECT *
FROM directors
WHERE name LIKE 'S%';

-- ---------------------------------------------------------------------
-- Question 6: Count female directors.
-- Gender encoding: 0 or 2 = Male, 1 = Female
-- Result: 150
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 1;

-- ---------------------------------------------------------------------
-- Question 7: Find the name of the 10th first women directors.
-- Result: Angelina Jolie (id = 5086)
-- ---------------------------------------------------------------------
SELECT name
FROM directors
WHERE gender = 1
ORDER BY id ASC
LIMIT 1 OFFSET 9;

-- ---------------------------------------------------------------------
-- Question 8: What are the 3 most popular movies?
-- Result: Jurassic World, Captain America: Civil War, Avatar
-- ---------------------------------------------------------------------
SELECT original_title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- ---------------------------------------------------------------------
-- Question 9: What are the 3 most bankable movies?
-- Ranked by box office revenue
-- Result: Avatar, Titanic, The Avengers
-- ---------------------------------------------------------------------
SELECT original_title, revenue, budget
FROM movies
ORDER BY revenue DESC
LIMIT 3;

-- ---------------------------------------------------------------------
-- Question 10: What is the most awarded average vote since January 1st, 2000?
-- Tie-safe: returns every movie sharing the highest vote_average
-- Result: 3-way tie at 7.6 (The Dark Knight Rises, Toy Story 3,
--         The Hobbit: The Desolation of Smaug)
-- ---------------------------------------------------------------------
SELECT original_title, vote_average, vote_count, release_date
FROM movies
WHERE release_date >= '2000-01-01'
  AND vote_average = (
      SELECT MAX(vote_average)
      FROM movies
      WHERE release_date >= '2000-01-01'
  )
ORDER BY vote_count DESC;

-- ---------------------------------------------------------------------
-- Question 11: Which movie(s) were directed by Brenda Chapman?
-- Result: Empty set (Brenda Chapman, id = 4801, has no linked movie)
-- ---------------------------------------------------------------------
SELECT m.original_title
FROM movies m
JOIN directors d ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- ---------------------------------------------------------------------
-- Question 12: Which director made the most movies?
-- Tie-safe: returns every director sharing the highest movie count
-- Result: 3-way tie at 3 movies (Gore Verbinski, Peter Jackson, Sam Raimi)
-- ---------------------------------------------------------------------
SELECT d.id, d.name, COUNT(m.id) AS movie_count
FROM directors d
JOIN movies m ON d.id = m.director_id
GROUP BY d.id, d.name
HAVING COUNT(m.id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM movies
        GROUP BY director_id
    ) AS director_counts
)
ORDER BY d.name ASC;

-- ---------------------------------------------------------------------
-- Question 13: Which director is the most bankable?
-- Result: James Cameron ($4,632,999,275 total revenue)
-- ---------------------------------------------------------------------
SELECT d.id, d.name, SUM(m.revenue) AS total_revenue, SUM(m.budget) AS total_budget
FROM directors d
JOIN movies m ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;
