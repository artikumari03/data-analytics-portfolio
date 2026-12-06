-- PRSQL-02 Medical Data History | Question 14: Based on the cities that our patients live in, show unique cities that are in province_id 'NS'
USE project_medical_data_history;

SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';
