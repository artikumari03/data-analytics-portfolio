-- PRSQL-02 Medical Data History | Question 24: Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
USE project_medical_data_history;

SELECT city, COUNT(*) AS num_patients
FROM patients
GROUP BY city
ORDER BY num_patients DESC, city ASC;
