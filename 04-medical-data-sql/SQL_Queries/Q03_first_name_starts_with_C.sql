-- PRSQL-02 Medical Data History | Question 3: Show first name of patients that start with the letter 'C'
USE project_medical_data_history;

SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';
