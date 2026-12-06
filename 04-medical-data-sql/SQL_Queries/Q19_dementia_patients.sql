-- PRSQL-02 Medical Data History | Question 19: Show patient_id, first_name, last_name from patients whose diagnosis is 'Dementia'.
-- Primary diagnosis is stored in the admissions table
USE project_medical_data_history;

SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';
