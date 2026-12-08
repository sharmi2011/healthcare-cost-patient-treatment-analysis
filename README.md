# 🏥 Healthcare Cost & Patient Treatment Analysis

A data analytics project analyzing hospital patient records to understand medical billing, patient counts, admission types, insurance billing, and length of hospital stay.

**Tools:** Python | MySQL | Excel | Power BI

> **Note:** This project uses a practice healthcare dataset for analysis.

---

## 📊 Project Overview

This project follows a simple step-by-step data analysis process:

**Data Cleaning → Exploring Data (EDA) → MySQL Analysis → Excel Analysis → Power BI Dashboard → Key Findings**

The goal is to see how patient numbers, hospital stay lengths, insurance providers, and admission types affect total billing.

---

## ❓ Questions Answered

- Which medical conditions have the highest total billing?
- Which medical conditions have the most patients?
- Which insurance providers have the highest total billing?
- Which admission types have the highest total billing?
- How are patients divided across different admission types?
- How does average billing change based on how many days a patient stays?

---

## 🧹 Data Cleaning

Data was cleaned using **Python**:

- Removed **534 duplicate records**
- Removed **106 invalid records with negative billing amounts**
- Checked for missing values
- Checked admission and discharge dates
- Created a **Length of Stay** column (in days)
- Final clean dataset: **54,860 rows × 16 columns**

---

## 🛠️ Tools Used

- **Python** — Data cleaning and exploring trends
- **MySQL** — Querying and summarizing patient and billing data
- **Excel** — Pivot tables, data checks, and formatting
- **Power BI** — Building an interactive dashboard with DAX, KPI cards, charts, and filters

---

## 📈 Power BI Dashboard

The dashboard tracks:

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

## 💡 Key Findings

- **Most Common Condition:** **Arthritis** had the highest number of patients (**9,207 patients**).
- **Least Common Condition:** **Asthma** had the lowest number of patients (**9,077 patients**).
- **Top Admission Type:** **Elective admissions** had the highest patient count (**18,437 patients**).
- **Average Billing:** Approximately **25,594.63** per patient.
- **Average Hospital Stay:** Approximately **15.50 days**.
- **Billing Range:** Ranged from approximately **9.24 to 52,764.28**.

---

## 📁 Project Files

- `Healthcare_Cost_Patient_Treatment_Analysis.ipynb` — Python data cleaning and exploration
- `healthcare_analysis.sql` — MySQL queries
- `Healthcare_Cost_Patient_Treatment_Analysis.xlsx` — Excel analysis
- `Healthcare_Cost_Patient_Treatment_Analysis.pbix` — Power BI dashboard
- `Dashboard.png` — Dashboard preview
