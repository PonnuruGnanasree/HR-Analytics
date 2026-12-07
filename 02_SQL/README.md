# 🧮 MySQL Queries

`HR_ANALYSIS.sql` does the following:

1. Creates the `hr_1` and `hr_2` tables
2. Loads the CSV files from `01_Datasets`
3. Joins both tables in a view called `hr`
4. Answers the 6 project KPIs
5. Adds 5 deeper analyses using **CTEs** and **window functions** (`RANK`, `DENSE_RANK`)

## KPIs covered
* Attrition rate by department
* Average hourly rate of male research scientists
* Attrition rate by monthly income band
* Average working years by department
* Job role vs work-life balance
* Attrition rate vs years since last promotion

## Extra analysis
* Attrition by department and gender (ranked)
* Job satisfaction vs attrition
* Overtime vs attrition
* Top 3 job roles by income in each department
* Attrition by age group

## How to run
1. Copy `HR_1.csv` and `HR_2.csv` to your MySQL upload folder (find it with `SHOW VARIABLES LIKE 'secure_file_priv';`)
2. Open `HR_ANALYSIS.sql` in MySQL Workbench and run it
