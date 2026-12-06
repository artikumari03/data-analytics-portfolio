-- PRSQL-02 Medical Data History | Question 1: Show first name, last name, and gender of patients whose gender is 'M'
USE project_medical_data_history;

SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';
