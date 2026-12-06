-- PRSQL-02 Medical Data History | Question 7: Show first name, last name, and the full province name of each patient.
USE project_medical_data_history;

SELECT p.first_name, p.last_name, pn.province_name
FROM patients p
JOIN province_names pn ON p.province_id = pn.province_id;
