# 🏥 Healthcare Cost & Patient Treatment Analysis

A data analytics project analyzing patient data to understand healthcare billing, patient distribution, admission patterns, insurance-provider billing, and length of stay.

**Tools:** Python | SQL | Excel | Power BI

> **Note:** This project uses a synthetic healthcare dataset for analytical purposes.

---

## 📊 Project Overview

This project follows an end-to-end data analytics workflow:

**Data Cleaning → EDA → SQL Analysis → Excel Analysis → Power BI Dashboard → Insights**

The analysis focuses on patient volume, billing patterns, admission types, insurance providers, and treatment duration.

---

## ❓ Business Questions

- Which medical conditions have the highest total billing?
- Which medical conditions have the highest patient count?
- Which insurance providers have the highest total billing?
- Which admission types have the highest total billing?
- How are patients distributed across admission types?
- How does average billing vary with length of stay?

---

## 🧹 Data Cleaning

Data was cleaned using **Python and Pandas**.

- Removed **534 duplicate records**
- Removed **106 invalid records with negative billing amounts**
- Checked missing values
- Validated admission and discharge dates
- Created the **Length of Stay** column
- Final dataset: **54,860 rows × 16 columns**

---

## 🛠️ Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib
- **SQL:** Aggregations, JOINs, CTEs, Window Functions, CASE
- **Excel:** Pivot Tables, Data Cleaning, Conditional Formatting
- **Power BI:** DAX, KPI Cards, Charts, Slicers, Dashboard

---

## 📈 Power BI Dashboard

The dashboard includes:

- Total Patients
- Total Billing
- Average Billing
- Average Length of Stay
- Total Billing by Medical Condition
- Patient Count by Medical Condition
- Total Billing by Insurance Provider
- Total Billing by Admission Type
- Patient Count by Admission Type
- Average Billing by Length of Stay

### Dashboard Preview

![Dashboard](Dashboard.png)

---

## 💡 Key Insights

- **Arthritis** had the highest patient count with **9,207 patients**.
- **Asthma** had the lowest patient count with **9,077 patients**.
- **Elective admissions** had the highest patient count with **18,437 patients**.
- The average billing amount was approximately **25,594.63**.
- The average length of stay was approximately **15.50 days**.
- Billing amounts ranged from approximately **9.24 to 52,764.28**.

---

## 📁 Project Files

- `Healthcare_Cost_Patient_Treatment_Analysis.ipynb` — Python analysis
- `healthcare_analysis.sql` — SQL analysis
- `Healthcare_Cost_Patient_Treatment_Analysis.xlsx` — Excel analysis
- `Healthcare_Cost_Patient_Treatment_Analysis.pbix` — Power BI dashboard
- `Dashboard.png` — Dashboard preview
