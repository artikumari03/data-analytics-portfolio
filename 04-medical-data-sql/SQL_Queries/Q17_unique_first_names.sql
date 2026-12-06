-- PRSQL-02 Medical Data History | Question 17: Show unique first names from the patients table which only occurs once in the list.
USE project_medical_data_history;

SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;
