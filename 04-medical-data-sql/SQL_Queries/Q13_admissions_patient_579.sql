-- PRSQL-02 Medical Data History | Question 13: Show the total number of admissions for patient_id 579.
USE project_medical_data_history;

SELECT patient_id, COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579
GROUP BY patient_id;
