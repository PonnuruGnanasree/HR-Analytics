# 🚀 HR Analytics Dashboard (End-to-End Project)
---

## 📌 Project Overview
This project is an end-to-end HR Analytics project built using Excel, MySQL, Power BI, and Tableau as part of the ExcelR Project Bootcamp (Group 6).

Analyzed 50,000 employee records to understand attrition, salary, working years, work-life balance, and promotions, so HR teams can make data-driven decisions.

![Power BI Dashboard](images/powerbi_dashboard.png)

---

🎯 Business Problem
--

Organizations often struggle with:

* High employee attrition
* Lack of visibility into workforce trends
* Not knowing which factors actually make employees leave

This project answers: **How many employees are leaving, from where, and does salary, promotion, or work-life balance explain it?**

---

## 🛠️ Tools & Technologies

* **Excel** → Data Cleaning & Excel Dashboard
* **MySQL** → KPI Queries (Joins, CTEs, Window Functions)
* **Power BI** → Interactive Dashboard
* **Tableau** → Visual Storytelling
* **PowerPoint** → Final Presentation

---

## 📂 Dataset

* **HR_1.xlsx** → 50,000 rows: Age, Gender, Department, Job Role, Job Level, Satisfaction, Attrition
* **HR_2.xlsx** → 50,000 rows: Monthly Income, Overtime, Working Years, Years at Company, Years Since Last Promotion, Work-Life Balance

Both files are joined on **Employee Number = Employee ID**. No duplicates and no missing values.

---

## 📊 Key Numbers

* 👥 Total Employees: **50,000**
* 🚪 Employees Left: **25,105**
* ✅ Active Employees: **24,895**
* 📉 Attrition Rate: **50.21%**
* 💰 Average Monthly Income: **26,016**
* 🎂 Average Age: **39**
* 🏢 Average Years at Company: **10.8**

---

## 📌 KPIs

1️⃣ **Average Attrition Rate for All Departments** → 50.21% overall. Highest in Research & Development (51.21%), lowest in Hardware (49.44%)

2️⃣ **Average Hourly Rate of Male Research Scientist** → 114.45

3️⃣ **Attrition Rate vs Monthly Income** → around 50% in every income group (49.95% – 50.66%)

4️⃣ **Average Working Years for Each Department** → about 20.5 years in every department (20.30 – 20.65)

5️⃣ **Job Role vs Work-Life Balance** → Research Scientist highest (2.51), Sales Executive lowest (2.47)

6️⃣ **Attrition Rate vs Years Since Last Promotion** → stays between 48% and 51%

---

## 📈 Key Insights

* Attrition is very high: about **half of all employees have left**
* Attrition is **almost the same in every department, role, gender, age group, and income group** (all close to 50%)
* **Salary does not explain attrition**: low and high earners leave at nearly the same rate
* **Job satisfaction and overtime also make very little difference**
* **Sales Executives** have the lowest work-life balance score
* Since no single factor stands out, the real reasons are probably things not in this data (manager, career growth, exit reasons)

---

## 📊 Dashboards

### 🔹 Power BI
![Power BI Dashboard](images/powerbi_dashboard.png)

### 🔹 Tableau
![Tableau Dashboard](images/tableau_dashboard.png)

### 🔹 Excel
![Excel Dashboard](images/excel_dashboard.png)

**Filters (Slicers):** Department, Job Role, Gender

---

## 📁 Project Structure

```
HR-Analytics/
│
├── 01_Datasets/             → HR_1, HR_2 (Excel + CSV)
├── 02_SQL/                  → MySQL queries
├── 03_Excel_Dashboard/      → Excel dashboard
├── 04_PowerBI_Dashboard/    → Power BI dashboard
├── 05_Tableau_Dashboard/    → Tableau dashboard
├── 06_Presentation/         → Final presentation
├── images/                  → Dashboard screenshots
└── README.md
```

---

## 🚀 How to Run the Project

1. Load `HR_1.csv` and `HR_2.csv` into MySQL
2. Run `02_SQL/HR_ANALYSIS.sql`
3. Open the dashboards:
   * Excel → `03_Excel_Dashboard`
   * Power BI → `04_PowerBI_Dashboard`
   * Tableau → `05_Tableau_Dashboard`

---

## ⭐ Conclusion

This project shows how HR data can be turned into clear insights using Excel, SQL, Power BI, and Tableau. The biggest learning: attrition was high everywhere, so the next step for HR is to collect better data on why employees leave.
