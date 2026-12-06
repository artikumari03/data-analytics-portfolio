# IMDB Movies Database Analysis (SQL)

**Tools:** MySQL, MySQL Workbench

## Business problem
Answer 13 business questions about movies and directors: popularity, box-office performance, ratings, director productivity and gender representation.

## Dataset
The `project_movie_database` schema has two related tables:
- `directors` (2,349 rows)
- `movies` (47 rows)

They are linked one-to-many on `movies.director_id` → `directors.id`.

## SQL techniques used
- Filtering with `WHERE`, `IN`, `LIKE`
- Sorting and `LIMIT` / `OFFSET`
- `JOIN`, `GROUP BY` and `HAVING`, with aggregations (`COUNT`, `SUM`, `MAX`)
- Tie-safe subqueries, so tied results (such as a 3-way tie for the top rating) are all returned

## Key findings
- **Box office:** the 47 movies earned **$38.5B** in total, an average of $819M per film against an average budget of $218M.
- **Most bankable director:** **James Cameron**, with $4.63B from two films (Avatar and Titanic), a 10.6x revenue-to-budget ratio and 12% of all revenue.
- **Top movies by revenue:** Avatar ($2.79B), Titanic ($1.85B), The Avengers ($1.52B).
- **Representation:** only **6.39%** of directors are female (150 of 2,349).
- **Highest rated since 2000:** a 3-way tie at 7.6 (The Dark Knight Rises, Toy Story 3, The Hobbit: The Desolation of Smaug).
- **Most films:** Gore Verbinski, Peter Jackson and Sam Raimi tie with 3 films each.

![Top bankable movies and directors](images/box_office_summary.png)

## Files
| File | What it is |
| --- | --- |
| `PRSQL-01_IMDB_Movies_All_Queries.sql` | All 13 queries in one script, with comments and results |
| `SQL_Queries/` | One `.sql` file per question |
| `PRSQL-01_IMDB_Movies_Submission_Report.docx` | Report with the schema, verified outputs and insights |
