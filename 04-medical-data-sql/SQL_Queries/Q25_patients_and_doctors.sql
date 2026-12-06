-- PRSQL-02 Medical Data History | Question 25: Show first name, last name and role of every person that is either patient or doctor. The roles are either 'Patient' or 'Doctor'
USE project_medical_data_history;

SELECT first_name, last_name, 'Patient' AS role
FROM patients
UNION ALL
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;
