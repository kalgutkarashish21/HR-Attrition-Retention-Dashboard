# HR Employee Attrition & Retention Dashboard

An end-to-end data analytics project built to identify employee turnover trends, high-risk departments and roles, and the key drivers behind attrition.

![HR Attrition & Retention Executive Dashboard](dashboard_overview.png)

## Tools & Workflow
* **Excel (Power Query):** Cleaned the raw Kaggle HR dataset (1,470 employee records), verified data types, and created a custom `Tenure Bucket` column using Conditional Columns on `YearsAtCompany`.
* **PostgreSQL:** Validated headline KPIs, department breakdowns, and attrition rates using SQL queries (`COUNT`, `AVG`, `WHERE`, `GROUP BY`).
* **Power BI & DAX:** Built an interactive one-page executive dashboard with a dedicated `_Measures` table, safe `DIVIDE()` attrition calculations, cross-filtering slicers (`Department` and `OverTime`), and role-level visual breakdowns.

## Executive Summary
* **Total Employees:** 1,470
* **Employees Left:** 237
* **Active Employees:** 1,233
* **Overall Attrition Rate:** 16.12%
* **Average Monthly Income:** $6,503

## Key Insights
* **Rate vs. Headcount:** **Sales** has the highest attrition rate at **20.63%** (92 of 446 employees left), followed by **Human Resources** at **19.05%** (12 of 63) and **Research & Development** at **13.84%** (133 of 961). However, **R&D** lost the largest total number of employees (**133**).
* **OverTime Burnout:** Employees working overtime leave at **30.53%** (127 of 416) compared to **10.44%** (110 of 1,054) for non-overtime staff—nearly **3x higher**—even though average monthly pay is nearly identical (**$6,549** vs. **$6,485**). In **Sales**, overtime attrition rises to **37.50%**.
* **Early-Tenure Turnover:** **New Hires (0–2 years)** leave at **29.82%**, far above **Mid-Tenure (3–5 years)** at **13.82%**, **Experienced (6–10 years)** at **12.28%**, and **Veterans (10+ years)** at **8.13%**.
* **Highest-Risk Roles:** **Sales Representatives** (**39.76%**), **Laboratory Technicians** (**23.94%**), and **Human Resources** (**23.08%**) show the highest role-level attrition. *(Note: The `Manager` bar appears at **4.90%** overall—driven by **5.41%** in Sales and **5.56%** in R&D—and hides under the HR slicer because 0 HR managers left.)*
* **Compensation Gap:** Across every department, employees who left earned noticeably less than those who stayed:
  * **Human Resources:** $3,716 (left) vs. $7,346 (stayed)
  * **Research & Development:** $4,108 (left) vs. $6,630 (stayed)
  * **Sales:** $5,908 (left) vs. $7,232 (stayed)

## Recommended Actions
1. **Audit & Rebalance Overtime Workloads:** Prioritize **Sales** and **R&D** to reduce excessive overtime hours and prevent burnout-driven exits.
2. **Strengthen New-Hire Onboarding:** Focus retention check-ins and mentoring within the first 0–2 years where attrition peaks at **29.82%**.
3. **Review Compensation in High-Risk Roles:** Benchmark entry-level pay for **Sales Representatives** and **Laboratory Technicians** against market rates.

## Repository Files
* `HR_Attrition_Dashboard.pbix` — Interactive Power BI dashboard file
* `hr_attrition_analysis.sql` — PostgreSQL validation and deep-dive queries
* `HR_Attrition_Clean.csv` — Cleaned dataset used in the model
* `dashboard_overview.png` — Unfiltered overview screenshot of the dashboard
