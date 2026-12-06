-- PRSQL-02 Medical Data History | Question 11: Show the total number of admissions
USE project_medical_data_history;

SELECT COUNT(*) AS total_admissions
FROM admissions;
