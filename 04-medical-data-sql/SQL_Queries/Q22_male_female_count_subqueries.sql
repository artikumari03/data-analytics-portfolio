-- PRSQL-02 Medical Data History | Question 22: Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
-- This question repeats Q21 in the brief. Method 2: scalar subqueries
USE project_medical_data_history;

SELECT
    (SELECT COUNT(*) FROM patients WHERE gender = 'M') AS male_count,
    (SELECT COUNT(*) FROM patients WHERE gender = 'F') AS female_count;
