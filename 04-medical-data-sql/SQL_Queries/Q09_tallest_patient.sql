-- PRSQL-02 Medical Data History | Question 9: Show the first_name, last_name, and height of the patient with the greatest height.
-- Tie-safe: returns every patient sharing the maximum height
USE project_medical_data_history;

SELECT first_name, last_name, height
FROM patients
WHERE height = (SELECT MAX(height) FROM patients);
