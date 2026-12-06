-- PRSQL-02 Medical Data History | Question 4: Show first name and last name of patients whose weight is within the range of 100 to 120 (inclusive)
USE project_medical_data_history;

SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;
