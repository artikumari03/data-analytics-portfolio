-- PRSQL-02 Medical Data History | Question 29: Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.
USE project_medical_data_history;

SELECT province_id, SUM(height) AS sum_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;
