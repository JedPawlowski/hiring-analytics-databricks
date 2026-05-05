-- Databricks notebook source
USE hr_project;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_data_quality AS
SELECT
    client_code,
    COUNT(*) AS total_rows,

    -- missing critical fields
    SUM(CASE 
        WHEN application_ref IS NULL 
        THEN 1 ELSE 0 
    END) AS missing_application_ref,

    SUM(CASE
        WHEN candidate_ref IS NULL 
        THEN 1 ELSE 0 
    END) AS missing_candidate_ref,

    -- invalid hiring logic
    SUM(CASE
        WHEN start_date IS NOT NULL AND applied_date IS NULL 
        THEN 1 ELSE 0 
    END) AS invalid_hiring_flow,

    -- negative durations
    SUM(CASE
        WHEN days_to_hire < 0
        THEN 1 ELSE 0
    END) AS negative_days_to_hire,

    -- duplicates
    COUNT(*) - COUNT(DISTINCT application_ref) AS duplicate_applications
      
FROM silver_applications
GROUP BY client_code;

-- COMMAND ----------

SELECT * FROM gold_data_quality;

-- COMMAND ----------

-- TEST 1: no duplicate applications
SELECT
    application_ref,
    COUNT(*) as count
  FROM fact_applications
  GROUP BY application_ref
  HAVING count > 1;

-- COMMAND ----------

-- TEST 2: no negative hiring duration
SELECT *
FROM fact_applications
WHERE days_to_hire < 0;

-- COMMAND ----------

-- TEST 3: hired must have start date
SELECT *
FROM fact_applications
WHERE start_date IS NULL AND is_hired = 1;

-- COMMAND ----------

-- SANITY CHECK 1: hiring rate
SELECT
    ROUND(SUM(is_hired) * 1.0 / COUNT(*), 7) AS hire_rate
FROM fact_applications;

-- COMMAND ----------

-- SANITY CHECK 2: avg time to hire
SELECT
    ROUND(AVG(days_to_hire), 2) AS avg_days_to_hire
FROM fact_applications
WHERE is_hired > 0;

-- COMMAND ----------

-- SANITY CHECK 3: funnel distribution
SELECT
    COUNT(*) AS total_applications,
    SUM(is_hired) AS hires,
    SUM(is_rejected) AS rejected,
    SUM(is_withdrawn) AS withdrawn
FROM fact_applications;