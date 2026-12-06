-- PRSQL-02 Medical Data History | Question 21: Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
-- Method 1: conditional aggregation
USE project_medical_data_history;

SELECT SUM(gender = 'M') AS male_count,
       SUM(gender = 'F') AS female_count
FROM patients;
