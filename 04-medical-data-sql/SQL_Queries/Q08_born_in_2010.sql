-- PRSQL-02 Medical Data History | Question 8: Show how many patients have a birth_date with 2010 as the birth year.
USE project_medical_data_history;

SELECT COUNT(*) AS patients_born_2010
FROM patients
WHERE YEAR(birth_date) = 2010;
