-- PRSQL-02 Medical Data History | Question 33: Show patient_id, weight, height, isObese from the patients table. Display isObese as a boolean 0 or 1.
-- Obese: BMI = weight(kg) / height(m)^2 >= 30. Height is stored in cm.
USE project_medical_data_history;

SELECT patient_id, weight, height,
       CASE
           WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1
           ELSE 0
       END AS isObese
FROM patients;
