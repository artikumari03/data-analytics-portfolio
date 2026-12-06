-- PRSQL-02 Medical Data History | Question 28: Display each patient's full name in a single column: last_name in upper case, a comma, then first_name in lower case. Order by first_name descending. EX: SMITH,jane
USE project_medical_data_history;

SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS new_name_format
FROM patients
ORDER BY first_name DESC;
