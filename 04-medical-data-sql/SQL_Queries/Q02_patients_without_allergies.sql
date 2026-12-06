-- PRSQL-02 Medical Data History | Question 2: Show first name and last name of patients who do not have allergies.
USE project_medical_data_history;

SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;
