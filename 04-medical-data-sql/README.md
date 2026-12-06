# Medical Data History Analysis (SQL)

**Tools:** MySQL, MySQL Workbench

## Business problem
Answer 34 questions about a hospital database: patient demographics, allergies, admissions, diagnoses, geography and body measurements.

## Dataset
The `project_medical_data_history` schema has four related tables:
- `patients` (4,530 rows)
- `admissions` (5,067 rows)
- `doctors` (27 rows)
- `province_names` (13 rows)

## SQL techniques used
- Multi-table `JOIN`s across patients, admissions, doctors and provinces
- `GROUP BY` / `HAVING` for repeat admissions and unique names
- `UNION ALL` to combine patients and doctors
- `CASE` expressions for weight groups and a BMI-based obesity flag
- Scalar subqueries and conditional aggregation
- String functions (`CONCAT`, `UPPER`, `LOWER`, `LENGTH`)
- Date functions (`YEAR`, `DAY`)
- `COALESCE` for missing values

## Key findings
- **Demographics:** 4,530 patients, **54.5% male**, born between 1918 and 2018.
- **Geography:** **94.9%** of patients are in Ontario, and Hamilton alone holds **42.8%** (1,938 patients).
- **Allergies:** 45.5% of patients have no recorded allergy. **Penicillin** is the most common (1,082 patients, 43.8% of those with an allergy).
- **Admissions:** 5,067 admissions. **9.5%** were same-day discharges, and 11 patients were readmitted for the same diagnosis (5 for Congestive Heart Failure).
- **Data quality:** 49.1% of patients meet the adult BMI 30 obesity threshold. The table includes infants and children, so this adult flag overstates obesity.
- **Access constraint:** the project login was read-only, so the `UPDATE` query was rejected. The intended result was shown with `COALESCE` instead.

## Files
| File | What it is |
| --- | --- |
| `PRSQL-02_Medical_Data_History_All_Queries.sql` | All 34 queries in one script, with comments |
| `SQL_Queries/` | One `.sql` file per question |
| `PRSQL-02_Medical_Data_History_Submission_Report.docx` | Report with the schema, verified outputs and insights |
