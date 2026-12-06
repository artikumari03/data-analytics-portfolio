-- PRSQL-02 Medical Data History | Question 12: Show all the columns from admissions where the patient was admitted and discharged on the same day.
USE project_medical_data_history;

SELECT *
FROM admissions
WHERE admission_date = discharge_date;
