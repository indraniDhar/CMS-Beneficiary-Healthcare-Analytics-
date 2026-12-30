# CMS Beneficiary Healthcare Analytics

## Project Overview

An end-to-end healthcare analytics portfolio project using CMS synthetic Medicare beneficiary and claims data. The project combines clinical domain knowledge with data quality assessment, chronic disease analysis and interactive dashboard development.

## Business Objectives

- Assess healthcare dataset quality and completeness.
- Identify chronic disease prevalence and demographic patterns.
- Examine the association between diabetes and congestive heart failure (CHF).
- Present findings to support population health planning.

## Dataset

CMS Data Entrepreneurs’ Synthetic Public Use Files (DE-SynPUF).

[Download Source Datasets](https://github.com/milwaukeedata/desynpuf/tree/master/1-sample-10000)

- Beneficiary Summary 2008, 2009 and 2010
- Inpatient Claims
- Outpatient Claims

Raw datasets are not duplicated in this repository.

## Tools and Technical Skills

| Tool | Application |
|---|---|
| Excel | Data validation, descriptive analysis and 2010 beneficiary analysis |
| PostgreSQL | Aggregations, CTEs, demographic analysis and prevalence calculations |
| Python (pandas) | Data exploration, validation and disease prevalence analysis |
| Power BI | DAX measures, interactive dashboards and data visualisation |

## Key Findings — 2009

Analysis of 9,856 beneficiary records:

| Metric | Result |
|---|---:|
| Diabetes prevalence | 42.14% |
| CHF prevalence | 34.56% |
| Cancer prevalence | 24.87% |
| CHF prevalence among beneficiaries with diabetes | 59.02% |
| CHF prevalence among beneficiaries without diabetes | 16.75% |
| CHF prevalence ratio | 3.52 |

CHF prevalence was higher among beneficiaries with diabetes. This is an unadjusted descriptive association, not evidence of causation.

## Healthcare Recommendations

- Consider diabetes and CHF management as priorities for population health planning.
- Explore age-specific disease patterns to inform preventive care planning.

## Repository Structure

| Directory | Contents |
|---|---|
| [01_Raw Data](./01_Raw%20Data) | Dataset source documentation |
| [02_Cleaned_Data](./02_Cleaned_Data) | Data quality and validation report |
| [03_Excel_Analysis](./03_Excel_Analysis) | 2010 beneficiary analysis |
| [04_SQL_Analysis](./04_SQL_Analysis) | PostgreSQL queries |
| [05_Python_Analysis](./05_Python_Analysis) | Python analysis notebook |
| [06_PowerBI_Dashboard](./06_PowerBI_Dashboard) | Interactive dashboard and PDF preview |
| [07_Project_Report](./07_Project_Report) | One-page analytical insight report |

## How to Explore the Project

1. Review the data source documentation and validation report.
2. Explore the Excel workbook, SQL queries and Python notebook.
3. Open the dashboard PDF for a quick visual overview or the PBIX file using Power BI Desktop.
4. Read the final project report for findings and recommendations.

## Data Privacy and Limitations

- The project uses publicly available synthetic healthcare data.
- Historical synthetic data may not represent current Medicare populations.
- Inpatient claims have unresolved data quality issues documented in the validation report.
- Excel analysis uses 2010 data, while SQL, Python and Power BI analyses use 2009 data.
- Descriptive associations do not establish causality or clinical intervention effectiveness.

## Author

B.Sc. Nursing | Healthcare Analytics | Clinical Domain Knowledge | SQL | Excel | Python | Power BI

This project demonstrates the integration of healthcare knowledge and analytical tools to generate interpretable population health insights.
