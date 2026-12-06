-- PRSQL-02 Medical Data History | Question 34: Show patient_id, first_name, last_name, and attending doctor's specialty for patients with diagnosis 'Epilepsy' whose doctor's first name is 'Lisa'.
-- admissions.attending_doctor_id is matched to doctors.doctor_id (the brief's
-- rename note); the login is read-only, so the join maps the columns directly.
USE project_medical_data_history;

SELECT p.patient_id, p.first_name, p.last_name, d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';
