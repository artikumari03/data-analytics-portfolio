-- =====================================================================
-- Project Code : PRSQL-02
-- Project Title: Medical Data History (SQL)
-- Database     : project_medical_data_history
-- RDBMS / Tool : MySQL / MySQL Workbench
-- Submitted By : Arti
-- Date         : December 2, 2026
-- =====================================================================

USE project_medical_data_history;

-- ---------------------------------------------------------------------
-- Question 1: Show first name, last name, and gender of patients whose gender is 'M'
-- ---------------------------------------------------------------------
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- ---------------------------------------------------------------------
-- Question 2: Show first name and last name of patients who do not have allergies.
-- ---------------------------------------------------------------------
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- ---------------------------------------------------------------------
-- Question 3: Show first name of patients that start with the letter 'C'
-- ---------------------------------------------------------------------
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- ---------------------------------------------------------------------
-- Question 4: Show first name and last name of patients whose weight is within the range of 100 to 120 (inclusive)
-- ---------------------------------------------------------------------
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- ---------------------------------------------------------------------
-- Question 5: Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'
-- Note: the project login (dm_team4) has SELECT-only access, so the server
-- rejects the UPDATE with an access-denied error. The SELECT before it
-- shows the result the UPDATE would produce, without changing the table.
-- ---------------------------------------------------------------------
SELECT patient_id, first_name, last_name,
       COALESCE(allergies, 'NKA') AS allergies
FROM patients;

SET SQL_SAFE_UPDATES = 0;
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;
SET SQL_SAFE_UPDATES = 1;

-- ---------------------------------------------------------------------
-- Question 6: Show first name and last name concatenated into one column to show their full name.
-- ---------------------------------------------------------------------
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- ---------------------------------------------------------------------
-- Question 7: Show first name, last name, and the full province name of each patient.
-- ---------------------------------------------------------------------
SELECT p.first_name, p.last_name, pn.province_name
FROM patients p
JOIN province_names pn ON p.province_id = pn.province_id;

-- ---------------------------------------------------------------------
-- Question 8: Show how many patients have a birth_date with 2010 as the birth year.
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS patients_born_2010
FROM patients
WHERE YEAR(birth_date) = 2010;

-- ---------------------------------------------------------------------
-- Question 9: Show the first_name, last_name, and height of the patient with the greatest height.
-- Tie-safe: returns every patient sharing the maximum height
-- ---------------------------------------------------------------------
SELECT first_name, last_name, height
FROM patients
WHERE height = (SELECT MAX(height) FROM patients);

-- ---------------------------------------------------------------------
-- Question 10: Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000
-- ---------------------------------------------------------------------
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

-- ---------------------------------------------------------------------
-- Question 11: Show the total number of admissions
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- ---------------------------------------------------------------------
-- Question 12: Show all the columns from admissions where the patient was admitted and discharged on the same day.
-- ---------------------------------------------------------------------
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- ---------------------------------------------------------------------
-- Question 13: Show the total number of admissions for patient_id 579.
-- ---------------------------------------------------------------------
SELECT patient_id, COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579
GROUP BY patient_id;

-- ---------------------------------------------------------------------
-- Question 14: Based on the cities that our patients live in, show unique cities that are in province_id 'NS'
-- ---------------------------------------------------------------------
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- ---------------------------------------------------------------------
-- Question 15: Find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70
-- ---------------------------------------------------------------------
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160
  AND weight > 70;

-- ---------------------------------------------------------------------
-- Question 16: Show unique birth years from patients and order them by ascending.
-- ---------------------------------------------------------------------
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- ---------------------------------------------------------------------
-- Question 17: Show unique first names from the patients table which only occurs once in the list.
-- ---------------------------------------------------------------------
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;

-- ---------------------------------------------------------------------
-- Question 18: Show patient_id and first_name from patients where their first_name starts and ends with 's' and is at least 6 characters long.
-- ---------------------------------------------------------------------
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
  AND LENGTH(first_name) >= 6;

-- ---------------------------------------------------------------------
-- Question 19: Show patient_id, first_name, last_name from patients whose diagnosis is 'Dementia'.
-- Primary diagnosis is stored in the admissions table
-- ---------------------------------------------------------------------
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- ---------------------------------------------------------------------
-- Question 20: Display every patient's first_name. Order the list by the length of each name and then alphabetically.
-- ---------------------------------------------------------------------
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name;

-- ---------------------------------------------------------------------
-- Question 21: Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
-- Method 1: conditional aggregation
-- ---------------------------------------------------------------------
SELECT SUM(gender = 'M') AS male_count,
       SUM(gender = 'F') AS female_count
FROM patients;

-- ---------------------------------------------------------------------
-- Question 22: Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
-- This question repeats Q21 in the brief. Method 2: scalar subqueries
-- ---------------------------------------------------------------------
SELECT
    (SELECT COUNT(*) FROM patients WHERE gender = 'M') AS male_count,
    (SELECT COUNT(*) FROM patients WHERE gender = 'F') AS female_count;

-- ---------------------------------------------------------------------
-- Question 23: Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
-- ---------------------------------------------------------------------
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- ---------------------------------------------------------------------
-- Question 24: Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
-- ---------------------------------------------------------------------
SELECT city, COUNT(*) AS num_patients
FROM patients
GROUP BY city
ORDER BY num_patients DESC, city ASC;

-- ---------------------------------------------------------------------
-- Question 25: Show first name, last name and role of every person that is either patient or doctor. The roles are either 'Patient' or 'Doctor'
-- ---------------------------------------------------------------------
SELECT first_name, last_name, 'Patient' AS role
FROM patients
UNION ALL
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;

-- ---------------------------------------------------------------------
-- Question 26: Show all allergies ordered by popularity. Remove NULL values from query.
-- ---------------------------------------------------------------------
SELECT allergies, COUNT(*) AS total_patients
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_patients DESC;

-- ---------------------------------------------------------------------
-- Question 27: Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.
-- ---------------------------------------------------------------------
SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;

-- ---------------------------------------------------------------------
-- Question 28: Display each patient's full name in a single column: last_name in upper case, a comma, then first_name in lower case. Order by first_name descending. EX: SMITH,jane
-- ---------------------------------------------------------------------
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS new_name_format
FROM patients
ORDER BY first_name DESC;

-- ---------------------------------------------------------------------
-- Question 29: Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.
-- ---------------------------------------------------------------------
SELECT province_id, SUM(height) AS sum_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

-- ---------------------------------------------------------------------
-- Question 30: Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'
-- ---------------------------------------------------------------------
SELECT MAX(weight) - MIN(weight) AS weight_delta
FROM patients
WHERE last_name = 'Maroni';

-- ---------------------------------------------------------------------
-- Question 31: Show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.
-- ---------------------------------------------------------------------
SELECT DAY(admission_date) AS day_number,
       COUNT(*) AS number_of_admissions
FROM admissions
GROUP BY day_number
ORDER BY number_of_admissions DESC;

-- ---------------------------------------------------------------------
-- Question 32: Show all of the patients grouped into weight groups. Show the total amount of patients in each weight group. Order the list by the weight group descending.
-- e.g. 100-109 kg = 100 weight group, 110-119 kg = 110 weight group
-- ---------------------------------------------------------------------
SELECT FLOOR(weight / 10) * 10 AS weight_group,
       COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- ---------------------------------------------------------------------
-- Question 33: Show patient_id, weight, height, isObese from the patients table. Display isObese as a boolean 0 or 1.
-- Obese: BMI = weight(kg) / height(m)^2 >= 30. Height is stored in cm.
-- ---------------------------------------------------------------------
SELECT patient_id, weight, height,
       CASE
           WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1
           ELSE 0
       END AS isObese
FROM patients;

-- ---------------------------------------------------------------------
-- Question 34: Show patient_id, first_name, last_name, and attending doctor's specialty for patients with diagnosis 'Epilepsy' whose doctor's first name is 'Lisa'.
-- admissions.attending_doctor_id is matched to doctors.doctor_id (the brief's
-- rename note); the login is read-only, so the join maps the columns directly.
-- ---------------------------------------------------------------------
SELECT p.patient_id, p.first_name, p.last_name, d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';
