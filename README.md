# Diabetes Patient Readmission Analysis

Analysis of 69,973 diabetic inpatient records across the US. 130 US Hospitals were selected to see what sort of factors drive 30 day hospital readmissions.

## Links
* [Interactive Tableau Dashboard](https://public.tableau.com/views/DiabeticInpatientReadmissions/30-Dayreadmissiondashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
* [Original Dataset (UCI / Kaggle)](https://www.kaggle.com/datasets/brandao/diabetes)

## Main Takeaway
Patients with 3+ prior inpatient visits were readmitted at nearly triple the overall rate (26.45% vs 8.97%). Prior hospital visits stood out as the clearest group to flag for follow up care after discharge.

## What I Did
* Cleaned the patient records in SQL.
* Queried readmission trends across patient history and hospital stays.
* Exported the summary results and built a Tableau Public dashboard to visualize the patterns.

## Dashboard Preview
![Diabetes Readmission Dashboard](images/dash_prev.png)

## Tools
SQL, Tableau Public

## Data
Raw CSVs (`diabetic_data.csv`, `IDS_mapping.csv`) are excluded via `.gitignore` due to file size. Download them from the link above in the README and place them in `data/raw/` to reproduce the SQL cleaning steps.
