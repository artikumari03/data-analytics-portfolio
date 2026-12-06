-- PRSQL-02 Medical Data History | Question 16: Show unique birth years from patients and order them by ascending.
USE project_medical_data_history;

SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;
