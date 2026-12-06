-- PRSQL-02 Medical Data History | Question 10: Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000
USE project_medical_data_history;

SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);
