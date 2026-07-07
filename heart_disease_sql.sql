-- ============================================================
--  HEART DISEASE ANALYSIS PROJECT - SQL SCRIPT
--  Team Member: Vishal Kumawat
--  Project: Heart Disease Analysis using Tableau
--  NASSCOM Internship | ICFAI University Jaipur
-- ============================================================

-- STEP 1: Create & Select Database
CREATE DATABASE IF NOT EXISTS heart_disease_db;
USE heart_disease_db;

-- STEP 2: Create Table
DROP TABLE IF EXISTS heart_data;

CREATE TABLE heart_data (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    age         INT            COMMENT 'Age of patient in years',
    sex         TINYINT        COMMENT '1 = Male, 0 = Female',
    cp          TINYINT        COMMENT 'Chest pain type (0-3)',
    trestbps    INT            COMMENT 'Resting blood pressure (mm Hg)',
    chol        INT            COMMENT 'Serum cholesterol (mg/dl)',
    fbs         TINYINT        COMMENT 'Fasting blood sugar > 120 mg/dl (1=Yes, 0=No)',
    restecg     TINYINT        COMMENT 'Resting ECG result (0-2)',
    thalach     INT            COMMENT 'Maximum heart rate achieved',
    exang       TINYINT        COMMENT 'Exercise induced angina (1=Yes, 0=No)',
    oldpeak     DECIMAL(4,1)   COMMENT 'ST depression induced by exercise',
    slope       TINYINT        COMMENT 'Slope of peak exercise ST segment (0-2)',
    ca          TINYINT        COMMENT 'Number of major vessels (0-4)',
    thal        TINYINT        COMMENT 'Thalassemia (1=normal, 2=fixed, 3=reversible)',
    target      TINYINT        COMMENT '1 = Heart Disease Present, 0 = No Disease'
);

-- ============================================================
-- STEP 3: Import CSV Data
-- Run this command in MySQL Workbench:
-- Table Data Import Wizard > select heart_disease_dataset.csv
-- OR use LOAD DATA command below (update path first):
-- ============================================================
-- LOAD DATA LOCAL INFILE 'C:/path/to/heart_disease_dataset.csv'
-- INTO TABLE heart_data
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (age, sex, cp, trestbps, chol, fbs, restecg, thalach, exang, oldpeak, slope, ca, thal, target);

-- ============================================================
-- STEP 4: SQL OPERATIONS (Required Queries)
-- ============================================================

-- 4.1 SELECT - View all data
SELECT * FROM heart_data;

-- 4.2 SELECT specific columns
SELECT age, sex, cp, chol, trestbps, target FROM heart_data;

-- 4.3 WHERE - Patients WITH heart disease
SELECT * FROM heart_data WHERE target = 1;

-- 4.4 WHERE - Patients WITHOUT heart disease
SELECT * FROM heart_data WHERE target = 0;

-- 4.5 WHERE - Male patients with high cholesterol
SELECT * FROM heart_data WHERE sex = 1 AND chol > 250;

-- 4.6 WHERE - Female patients above 50
SELECT * FROM heart_data WHERE sex = 0 AND age > 50;

-- 4.7 GROUP BY + COUNT - Disease count by gender
SELECT 
    CASE WHEN sex = 1 THEN 'Male' ELSE 'Female' END AS Gender,
    COUNT(*) AS Total_Patients,
    SUM(target) AS Heart_Disease_Cases,
    COUNT(*) - SUM(target) AS No_Disease_Cases
FROM heart_data
GROUP BY sex;

-- 4.8 GROUP BY + COUNT - Disease count by chest pain type
SELECT 
    CASE 
        WHEN cp = 0 THEN 'Typical Angina'
        WHEN cp = 1 THEN 'Atypical Angina'
        WHEN cp = 2 THEN 'Non-Anginal Pain'
        ELSE 'Asymptomatic'
    END AS Chest_Pain_Type,
    COUNT(*) AS Total,
    SUM(target) AS Heart_Disease
FROM heart_data
GROUP BY cp
ORDER BY cp;

-- 4.9 GROUP BY - Patients by age group
SELECT 
    CASE 
        WHEN age < 40 THEN 'Below 40'
        WHEN age BETWEEN 40 AND 50 THEN '40-50'
        WHEN age BETWEEN 51 AND 60 THEN '51-60'
        ELSE 'Above 60'
    END AS Age_Group,
    COUNT(*) AS Total_Patients,
    SUM(target) AS Heart_Disease_Cases
FROM heart_data
GROUP BY Age_Group
ORDER BY Age_Group;

-- 4.10 ORDER BY - Oldest patients first
SELECT age, sex, chol, thalach, target 
FROM heart_data 
ORDER BY age DESC;

-- 4.11 COUNT - Total number of records
SELECT COUNT(*) AS Total_Records FROM heart_data;

-- 4.12 COUNT - Total heart disease cases
SELECT 
    COUNT(*) AS Total_Records,
    SUM(target) AS Heart_Disease_Count,
    COUNT(*) - SUM(target) AS No_Disease_Count
FROM heart_data;

-- 4.13 SUM - Total cholesterol across all patients
SELECT SUM(chol) AS Total_Cholesterol FROM heart_data;

-- 4.14 AVG - Average values
SELECT 
    ROUND(AVG(age), 1)      AS Avg_Age,
    ROUND(AVG(chol), 1)     AS Avg_Cholesterol,
    ROUND(AVG(trestbps), 1) AS Avg_Blood_Pressure,
    ROUND(AVG(thalach), 1)  AS Avg_Max_Heart_Rate
FROM heart_data;

-- 4.15 AVG - Compare averages for disease vs no disease
SELECT 
    CASE WHEN target = 1 THEN 'Heart Disease' ELSE 'No Disease' END AS Status,
    ROUND(AVG(age), 1)      AS Avg_Age,
    ROUND(AVG(chol), 1)     AS Avg_Cholesterol,
    ROUND(AVG(trestbps), 1) AS Avg_BP,
    ROUND(AVG(thalach), 1)  AS Avg_Max_HR
FROM heart_data
GROUP BY target;

-- ============================================================
-- STEP 5: AMOUNT OF DATA IN DB
-- ============================================================
SELECT 
    COUNT(*)                 AS Total_Rows,
    COUNT(DISTINCT age)      AS Unique_Ages,
    COUNT(DISTINCT sex)      AS Genders,
    MIN(age)                 AS Min_Age,
    MAX(age)                 AS Max_Age,
    MIN(chol)                AS Min_Cholesterol,
    MAX(chol)                AS Max_Cholesterol,
    (SELECT COUNT(*) FROM information_schema.COLUMNS 
     WHERE TABLE_NAME = 'heart_data' 
     AND TABLE_SCHEMA = 'heart_disease_db') AS Total_Columns
FROM heart_data;

-- ============================================================
-- STEP 6: CALCULATED FIELDS (Calculation Fields)
-- ============================================================

-- Calculation 1: Age Group
SELECT 
    id, age,
    CASE 
        WHEN age < 40 THEN 'Young (Below 40)'
        WHEN age BETWEEN 40 AND 55 THEN 'Middle-Aged (40-55)'
        ELSE 'Senior (Above 55)'
    END AS Age_Group
FROM heart_data;

-- Calculation 2: Cholesterol Category
SELECT 
    id, chol,
    CASE 
        WHEN chol < 200 THEN 'Desirable'
        WHEN chol BETWEEN 200 AND 239 THEN 'Borderline High'
        ELSE 'High'
    END AS Cholesterol_Category
FROM heart_data;

-- Calculation 3: BP Category
SELECT 
    id, trestbps,
    CASE 
        WHEN trestbps < 120 THEN 'Normal'
        WHEN trestbps BETWEEN 120 AND 139 THEN 'Prehypertension'
        ELSE 'Hypertension'
    END AS BP_Category
FROM heart_data;

-- Calculation 4: Risk Score (combination of factors)
SELECT 
    id, age, chol, trestbps,
    (CASE WHEN age > 55 THEN 1 ELSE 0 END +
     CASE WHEN chol > 240 THEN 1 ELSE 0 END +
     CASE WHEN trestbps > 140 THEN 1 ELSE 0 END +
     CASE WHEN fbs = 1 THEN 1 ELSE 0 END +
     CASE WHEN exang = 1 THEN 1 ELSE 0 END) AS Risk_Score,
    target
FROM heart_data;

-- Calculation 5: Disease Rate %
SELECT 
    ROUND((SUM(target) / COUNT(*)) * 100, 2) AS Disease_Rate_Percent
FROM heart_data;

-- Calculation 6: Average Max HR by Gender
SELECT 
    CASE WHEN sex = 1 THEN 'Male' ELSE 'Female' END AS Gender,
    ROUND(AVG(thalach), 1) AS Avg_Max_Heart_Rate
FROM heart_data
GROUP BY sex;

-- ============================================================
-- STEP 7: UTILIZATION OF DATA FILTERS (Views for Tableau)
-- ============================================================

-- Filter View 1: Male Patients Only
CREATE OR REPLACE VIEW v_male_patients AS
SELECT * FROM heart_data WHERE sex = 1;

-- Filter View 2: Female Patients Only
CREATE OR REPLACE VIEW v_female_patients AS
SELECT * FROM heart_data WHERE sex = 0;

-- Filter View 3: Heart Disease Patients Only
CREATE OR REPLACE VIEW v_disease_patients AS
SELECT * FROM heart_data WHERE target = 1;

-- Filter View 4: Senior patients (Above 55)
CREATE OR REPLACE VIEW v_senior_patients AS
SELECT * FROM heart_data WHERE age > 55;

-- Filter View 5: High Risk Patients
CREATE OR REPLACE VIEW v_high_risk AS
SELECT * FROM heart_data 
WHERE chol > 240 AND trestbps > 140 AND age > 55;

-- ============================================================
-- END OF SCRIPT
-- ============================================================
