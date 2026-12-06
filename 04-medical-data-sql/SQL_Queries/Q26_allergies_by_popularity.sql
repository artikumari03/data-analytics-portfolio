-- PRSQL-02 Medical Data History | Question 26: Show all allergies ordered by popularity. Remove NULL values from query.
USE project_medical_data_history;

SELECT allergies, COUNT(*) AS total_patients
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_patients DESC;
