-- PRSQL-02 Medical Data History | Question 15: Find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70
USE project_medical_data_history;

SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160
  AND weight > 70;
