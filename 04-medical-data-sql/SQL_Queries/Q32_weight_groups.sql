-- PRSQL-02 Medical Data History | Question 32: Show all of the patients grouped into weight groups. Show the total amount of patients in each weight group. Order the list by the weight group descending.
-- e.g. 100-109 kg = 100 weight group, 110-119 kg = 110 weight group
USE project_medical_data_history;

SELECT FLOOR(weight / 10) * 10 AS weight_group,
       COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;
