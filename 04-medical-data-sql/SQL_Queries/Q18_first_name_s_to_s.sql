-- PRSQL-02 Medical Data History | Question 18: Show patient_id and first_name from patients where their first_name starts and ends with 's' and is at least 6 characters long.
USE project_medical_data_history;

SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
  AND LENGTH(first_name) >= 6;
