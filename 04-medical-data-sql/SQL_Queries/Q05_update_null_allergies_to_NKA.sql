-- PRSQL-02 Medical Data History | Question 5: Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'
-- Note: the project login (dm_team4) has SELECT-only access, so the server
-- rejects the UPDATE with an access-denied error. The SELECT before it
-- shows the result the UPDATE would produce, without changing the table.
USE project_medical_data_history;

SELECT patient_id, first_name, last_name,
       COALESCE(allergies, 'NKA') AS allergies
FROM patients;

SET SQL_SAFE_UPDATES = 0;
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;
SET SQL_SAFE_UPDATES = 1;
