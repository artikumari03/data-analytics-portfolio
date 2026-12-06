# HR Analytics Dashboard

**Tools:** Microsoft Power BI, Excel, statistical testing (chi-square, 95% confidence intervals)

## Business problem
Understand the size, shape and stability of a company's workforce: hiring, location, diversity, age and attrition. Then recommend measurable actions to HR leadership.

## Dataset
- 22,214 employee records, hired between October 2000 and December 2020
- 14 columns: demographics, department, job title, location (Headquarters or Remote), hire date, termination date, city and state

## Dashboard
![HR Analytics dashboard](images/dashboard.png)

KPIs: **18,285 active employees**, **74.98% at headquarters**, **25.02% remote**, **average age 38.47**, plus hires by year, gender split, and headcount by state, department and race.

## Key findings
- **Attrition is 17.7% across the company.** Chi-square tests showed no significant difference by department (p = 0.45), gender (p = 0.35), race (p = 0.73) or state (p = 0.30). Retention work should cover the whole company, not one team.
- **The company is concentrated in one state.** 80.9% of active employees work in Ohio, and every employee in the six other states works remotely.
- **Hiring is steady and far above exits.** About 1,100 people are hired a year, against 166 recorded exits in 2020.
- **Leavers go mid-career.** The median tenure of leavers is 5.9 years, and 30.6% leave after 3 to 7 years.
- **Data quality issues were found.** 66 records show a hire date before the birth date, and 5,996 imply hiring under age 18.

![Attrition by department with confidence intervals](images/attrition_confidence_intervals.png)

## Recommendations
A phased 24-month plan:
1. Fix the data quality issues and start monthly workforce reporting.
2. Run a retention programme for employees in years 3 to 7.
3. Put succession plans in place for small teams (Auditing, Legal, Marketing).
4. Bring company attrition from 17.7% down to 15% or below.

## Files
| File | What it is |
| --- | --- |
| `HR_Analytics_Dashboard.pbix` | Power BI dashboard |
| `HR_Analytics_Report.docx` | Full analysis report with KPI definitions, statistical notes and action plan |
| `HR_Analytics_Presentation.pptx` | Stakeholder presentation |
| `HR_Dashboard_Visualizations.docx` | Dashboard and chart screenshots |
