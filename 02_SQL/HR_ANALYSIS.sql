-- =====================================================================
-- HR Analytics – MySQL 8 schema, data load and KPI queries
-- Data: 00_Datasets/HR_1.csv and HR_2.csv (50,000 employees, joined on employee number)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS hr_analysis;
USE hr_analysis;

-- ---------------------------------------------------------------------
-- 1. Tables (column names match the CSV headers exactly)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_1;
CREATE TABLE hr_1 (
    Age                     INT,
    Attrition               VARCHAR(3),
    BusinessTravel          VARCHAR(30),
    DailyRate               INT,
    Department              VARCHAR(50),
    DistanceFromHome        INT,
    Education               INT,
    EducationField          VARCHAR(50),
    EmployeeCount           INT,
    EmployeeNumber          INT PRIMARY KEY,
    EnvironmentSatisfaction INT,
    Gender                  VARCHAR(10),
    HourlyRate              INT,
    JobInvolvement          INT,
    JobLevel                INT,
    JobRole                 VARCHAR(50),
    JobSatisfaction         INT,
    MaritalStatus           VARCHAR(20)
);

DROP TABLE IF EXISTS hr_2;
CREATE TABLE hr_2 (
    EmployeeID               INT PRIMARY KEY,   -- "Employee ID" in the file
    MonthlyIncome            INT,
    MonthlyRate              INT,
    NumCompaniesWorked       INT,
    Over18                   CHAR(1),
    OverTime                 VARCHAR(3),
    PercentSalaryHike        INT,
    PerformanceRating        INT,
    RelationshipSatisfaction INT,
    StandardHours            INT,
    StockOptionLevel         INT,
    TotalWorkingYears        INT,
    TrainingTimesLastYear    INT,
    WorkLifeBalance          INT,
    YearsAtCompany           INT,
    YearsInCurrentRole       INT,
    YearsSinceLastPromotion  INT,
    YearsWithCurrManager     INT
);

-- ---------------------------------------------------------------------
-- 2. Load data
--    Copy the CSVs to the folder shown by: SHOW VARIABLES LIKE 'secure_file_priv';
--    or use MySQL Workbench > Table Data Import Wizard instead.
-- ---------------------------------------------------------------------
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/HR_1.csv'
INTO TABLE hr_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/HR_2.csv'
INTO TABLE hr_2
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Check: both should return 50000, and the join should too
SELECT (SELECT COUNT(*) FROM hr_1) AS hr_1_rows,
       (SELECT COUNT(*) FROM hr_2) AS hr_2_rows,
       (SELECT COUNT(*) FROM hr_1 JOIN hr_2 ON hr_1.EmployeeNumber = hr_2.EmployeeID) AS joined_rows;

-- One combined view used by every KPI below
CREATE OR REPLACE VIEW hr AS
SELECT h1.*, h2.*
FROM hr_1 h1
JOIN hr_2 h2 ON h1.EmployeeNumber = h2.EmployeeID;

-- ---------------------------------------------------------------------
-- 3. Headline KPIs
-- ---------------------------------------------------------------------
SELECT
    COUNT(*)                                                         AS total_employees,
    SUM(Attrition = 'Yes')                                           AS employees_left,
    SUM(Attrition = 'No')                                            AS active_employees,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)                           AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0)                                     AS avg_monthly_income,
    ROUND(AVG(Age), 1)                                               AS avg_age,
    ROUND(AVG(YearsAtCompany), 1)                                    AS avg_tenure_years
FROM hr;

-- KPI 1: Attrition rate by department
SELECT
    Department,
    COUNT(*)                                AS total_employees,
    SUM(Attrition = 'Yes')                  AS attrition_count,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)  AS attrition_rate_pct
FROM hr
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- KPI 2: Average hourly rate of male research scientists
SELECT ROUND(AVG(HourlyRate), 2) AS avg_hourly_rate
FROM hr
WHERE Gender = 'Male' AND JobRole = 'Research Scientist';

-- KPI 3: Attrition rate by monthly income band (quartile-based bands)
SELECT
    CASE
        WHEN MonthlyIncome < 13500 THEN '1. Under 13.5K'
        WHEN MonthlyIncome < 26000 THEN '2. 13.5K-26K'
        WHEN MonthlyIncome < 38500 THEN '3. 26K-38.5K'
        ELSE                            '4. 38.5K+'
    END                                     AS income_band,
    COUNT(*)                                AS total_employees,
    SUM(Attrition = 'Yes')                  AS attrition_count,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)  AS attrition_rate_pct
FROM hr
GROUP BY income_band
ORDER BY income_band;

-- KPI 4: Average working years by department
SELECT
    Department,
    ROUND(AVG(TotalWorkingYears), 2) AS avg_total_working_years,
    ROUND(AVG(YearsAtCompany), 2)    AS avg_years_at_company,
    COUNT(*)                         AS employees
FROM hr
GROUP BY Department
ORDER BY avg_total_working_years DESC;

-- KPI 5: Job role vs work-life balance
SELECT
    JobRole,
    ROUND(AVG(WorkLifeBalance), 2)                      AS avg_work_life_balance,
    ROUND(100 * AVG(WorkLifeBalance <= 2), 2)           AS pct_poor_balance,
    COUNT(*)                                            AS employees
FROM hr
GROUP BY JobRole
ORDER BY avg_work_life_balance DESC;

-- KPI 6: Attrition rate vs years since last promotion
SELECT
    YearsSinceLastPromotion,
    COUNT(*)                                AS total_employees,
    SUM(Attrition = 'Yes')                  AS attrition_count,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)  AS attrition_rate_pct
FROM hr
GROUP BY YearsSinceLastPromotion
ORDER BY YearsSinceLastPromotion;

-- ---------------------------------------------------------------------
-- 4. Deeper analysis (CTEs and window functions)
-- ---------------------------------------------------------------------

-- KPI 7: Attrition by department and gender, ranked within each department
WITH dept_gender AS (
    SELECT Department, Gender,
           COUNT(*)                               AS employees,
           ROUND(100 * AVG(Attrition = 'Yes'), 2) AS attrition_rate_pct
    FROM hr
    GROUP BY Department, Gender
)
SELECT *,
       RANK() OVER (PARTITION BY Department ORDER BY attrition_rate_pct DESC) AS rank_in_dept
FROM dept_gender
ORDER BY Department, rank_in_dept;

-- KPI 8: Does satisfaction relate to attrition? (one row per score 1-4)
SELECT
    JobSatisfaction                                AS score,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)         AS attrition_by_job_satisfaction_pct,
    COUNT(*)                                       AS employees
FROM hr
GROUP BY JobSatisfaction
ORDER BY score;

-- KPI 9: Overtime vs attrition
SELECT
    OverTime,
    COUNT(*)                                AS employees,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)  AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0)            AS avg_monthly_income
FROM hr
GROUP BY OverTime;

-- KPI 10: Top 3 job roles by average income in each department
WITH role_pay AS (
    SELECT Department, JobRole,
           ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income,
           COUNT(*)                     AS employees
    FROM hr
    GROUP BY Department, JobRole
),
ranked AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY Department ORDER BY avg_monthly_income DESC) AS pay_rank
    FROM role_pay
)
SELECT * FROM ranked WHERE pay_rank <= 3
ORDER BY Department, pay_rank;

-- KPI 11: Attrition by age group
SELECT
    CASE
        WHEN Age < 25 THEN '18-24'
        WHEN Age < 35 THEN '25-34'
        WHEN Age < 45 THEN '35-44'
        WHEN Age < 55 THEN '45-54'
        ELSE '55+'
    END                                     AS age_group,
    COUNT(*)                                AS employees,
    ROUND(100 * AVG(Attrition = 'Yes'), 2)  AS attrition_rate_pct
FROM hr
GROUP BY age_group
ORDER BY age_group;
