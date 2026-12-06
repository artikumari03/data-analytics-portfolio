-- PRSQL-02 Medical Data History | Question 23: Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
USE project_medical_data_history;

SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;
