-- PRSQL-02 Medical Data History | Question 20: Display every patient's first_name. Order the list by the length of each name and then alphabetically.
USE project_medical_data_history;

SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name;
