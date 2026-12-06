# HR Analytics – Employee Attrition (End to End)

An end-to-end group data analytics project on **50,000 employee records**, analysing attrition, pay, tenure, work-life balance and promotion history. Built with **Excel, MySQL, Power BI and Tableau** as part of the ExcelR Project Bootcamp (Group 6).

![Power BI dashboard](images/powerbi_dashboard.png)

## Business Problem
Attrition is expensive: every leaver means lost knowledge plus hiring and training costs. HR needs to know **how many employees leave, where, and whether pay, tenure, promotion or work-life balance explain it**, so retention budgets go where they will make a difference.

## Dataset
| File | Rows | Columns | Contents |
|------|------|---------|----------|
| `HR_1.xlsx` | 50,000 | 18 | Demographics and role: age, gender, department, job role, job level, satisfaction scores, attrition |
| `HR_2.xlsx` | 50,000 | 18 | Pay and career: monthly income, overtime, salary hike, total working years, years at company, years since last promotion, work-life balance |

The two files join one-to-one on `EmployeeNumber` (HR_1) = `Employee ID` (HR_2). Every employee appears in both files, with no duplicates and no missing values.

## KPIs (from the project brief)
| # | KPI | Result |
|---|-----|--------|
| 1 | Average attrition rate for all departments | **50.21%** overall; from 49.44% (Hardware) to 51.21% (R&D) |
| 2 | Average hourly rate of male research scientists | **114.45** |
| 3 | Attrition rate vs monthly income | 49.95%–50.66% across all four income quartiles |
| 4 | Average working years for each department | 20.30 (R&D) to 20.65 (Software) years |
| 5 | Job role vs work-life balance | 2.47 (Sales Executive) to 2.51 (Research Scientist), on a 1–4 scale |
| 6 | Attrition rate vs years since last promotion | 48%–51% for every group with 1,000+ employees |

### Headline numbers
| Total employees | Left | Active | Attrition rate | Avg monthly income | Avg age | Avg tenure |
|---|---|---|---|---|---|---|
| 50,000 | 25,105 | 24,895 | 50.21% | 26,016 | 39 | 10.8 years |

## Key Insights
1. **Attrition is very high at 50.21%:** half the workforce has left.
2. **It is spread evenly across every group.** Department, job role, gender, age, income band, overtime, job satisfaction and work-life balance each move attrition by **less than 2 percentage points** around 50%. No single factor in this data explains who leaves.
3. **Pay is not the driver.** Employees in the lowest income quartile leave at 50.13%, and those in the highest at 50.66%.
4. **Satisfaction scores don't separate leavers either.** Attrition is 50.04% at job-satisfaction score 1 and 50.16% at score 4.
5. **The workforce is experienced and uniform.** Every department averages about 20.5 total working years and 10.8 years at the company.
6. **Sales Executives report the weakest work-life balance** (2.47, with 51.8% scoring 1–2), but this does not translate into higher attrition.

Because attrition is about even across everything measured, the causes are likely **outside these fields** (manager quality, market demand, career prospects or exit reasons), and that is what the data shows HR should go and collect.

## Recommendations
- **Run exit interviews and stay surveys.** The current fields can't explain attrition, so HR needs data on *why* people leave.
- **Treat retention as company-wide.** Since no department or role stands out, targeted fixes in one area won't move the 50% figure.
- **Track attrition over time.** The dataset has no hire or exit dates. Adding them would show whether attrition is rising, seasonal or concentrated in the first year.
- **Review Sales Executive workload,** which has the lowest work-life balance score.

## Dashboards
| Power BI | Tableau | Excel |
|---|---|---|
| ![Power BI](images/powerbi_dashboard.png) | ![Tableau](images/tableau_dashboard.png) | ![Excel](images/excel_dashboard.png) |

All three dashboards have slicers for **Department, Job Role and Gender**.

## SQL
`02_SQL/HR_ANALYSIS.sql` creates the tables, loads the CSVs, joins them in a view, and answers the 6 brief KPIs plus 5 deeper questions using **CTEs and window functions** (`RANK`, `DENSE_RANK`), for example:

```sql
-- Top 3 job roles by average income in each department
WITH role_pay AS (
    SELECT Department, JobRole, ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income
    FROM hr
    GROUP BY Department, JobRole
)
SELECT *
FROM (SELECT *, DENSE_RANK() OVER (PARTITION BY Department ORDER BY avg_monthly_income DESC) AS pay_rank
      FROM role_pay) ranked
WHERE pay_rank <= 3;
```

## How to Run
1. **MySQL:** copy `01_Datasets/HR_1.csv` and `HR_2.csv` to your MySQL upload folder, which you can find with `SHOW VARIABLES LIKE 'secure_file_priv';`. Then run `02_SQL/HR_ANALYSIS.sql` in MySQL Workbench.
2. **Excel:** open `03_Excel_Dashboard/HR_Analytics_Dashboard.xlsb`.
3. **Power BI:** open `04_PowerBI_Dashboard/HR_Analytics_Dashboard.pbix` in Power BI Desktop.
4. **Tableau:** open `05_Tableau_Dashboard/HR_Analytics_Dashboard.twbx` in Tableau Desktop or Tableau Reader.

## Repository Structure
```
01_Datasets/            HR_1.xlsx, HR_2.xlsx (+ CSV copies for MySQL)
02_SQL/                 HR_ANALYSIS.sql
03_Excel_Dashboard/     HR_Analytics_Dashboard.xlsb
04_PowerBI_Dashboard/   HR_Analytics_Dashboard.pbix
05_Tableau_Dashboard/   HR_Analytics_Dashboard.twbx
06_Presentation/        HR_Analytics.pptx
images/                 Dashboard screenshots
```

## Tools
Excel (cleaning, pivots, dashboard) · MySQL 8 (KPI queries) · Power BI (DAX measures, interactive report) · Tableau (visual analytics) · PowerPoint

## Team – Group 6
Rahul Dnyaneshwar Tarale · Ponnuru Gnana Sree · Vinit Shah · Sama Deepika · Ananya Soni · Omkar Kumbhar · Anjana M

## Contact
**Ponnuru Gnana Sree**
- Email: ponnurugnanasree004@gmail.com
- LinkedIn: [linkedin.com/in/gnanasree-ponnuru](https://www.linkedin.com/in/gnanasree-ponnuru/)
