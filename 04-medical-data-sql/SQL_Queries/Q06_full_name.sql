-- PRSQL-02 Medical Data History | Question 6: Show first name and last name concatenated into one column to show their full name.
USE project_medical_data_history;

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;
