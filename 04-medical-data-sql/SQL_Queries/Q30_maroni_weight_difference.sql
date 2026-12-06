-- PRSQL-02 Medical Data History | Question 30: Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'
USE project_medical_data_history;

SELECT MAX(weight) - MIN(weight) AS weight_delta
FROM patients
WHERE last_name = 'Maroni';
