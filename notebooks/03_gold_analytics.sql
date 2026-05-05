-- Databricks notebook source
USE hr_project;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_funnel_overview AS
SELECT
    client_code,
    COUNT(*) AS total_applications,
    SUM(CASE WHEN applied_date IS NOT NULL THEN 1 ELSE 0 END) AS applied,
    SUM(CASE WHEN recruiter_interview_date IS NOT NULL THEN 1 ELSE 0 END) AS recruiter_interviews,
    SUM(CASE WHEN hiring_manager_interview_date IS NOT NULL THEN 1 ELSE 0 END) AS hiring_manager_interviews,
    SUM(CASE WHEN offer_made_date IS NOT NULL THEN 1 ELSE 0 END) AS offers_made,
    SUM(CASE WHEN is_hired = 1 THEN 1 ELSE 0 END) AS hires
FROM silver_applications
GROUP BY client_code;

-- COMMAND ----------

SELECT * FROM gold_funnel_overview;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_source_performance AS
SELECT
    client_code,
    source_medium,
    source_name,
    COUNT(*) AS applications,
    SUM(is_hired) AS hires,
    ROUND(SUM(is_hired) * 1.0 / COUNT(*), 4) AS conversion_rate,
    AVG(days_to_hire) AS avg_days_to_hire
FROM silver_applications
GROUP BY client_code, source_medium, source_name
ORDER BY client_code, conversion_rate DESC;

-- COMMAND ----------

SELECT * FROM gold_source_performance;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_recruiter_performance AS
SELECT
    client_code,
    recruiter_at_time_of_fill,
    COUNT(*) AS applications,
    SUM(is_hired) AS hires,
    ROUND(SUM(is_hired) * 1.0 / COUNT(*), 4) AS conversion_rate,
    ROUND(AVG(days_to_hire), 1) AS avg_days_to_hire
FROM silver_applications
GROUP BY client_code, recruiter_at_time_of_fill
ORDER BY client_code, hires DESC;

-- COMMAND ----------

SELECT * FROM gold_recruiter_performance;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_hiring_speed AS
SELECT
    client_code,
    hired_country,
    COUNT(*) AS hires,
    ROUND(AVG(days_to_hire), 1) AS avg_days_to_hire,
    PERCENTILE(days_to_hire, 0.5) AS median_days_to_hire
FROM silver_applications
WHERE is_hired = 1
GROUP BY client_code, hired_country
ORDER BY client_code;

-- COMMAND ----------

SELECT * FROM gold_hiring_speed;

-- COMMAND ----------

CREATE OR REPLACE TABLE gold_client_comparison AS
SELECT 
      client_code,
      ROUND(AVG(days_to_hire), 2) AS avg_days_to_hire,
      ROUND(SUM(is_hired) * 1.0 / COUNT(*), 7) AS conversion_rate
FROM silver_applications
GROUP BY client_code
ORDER BY client_code;

-- COMMAND ----------

SELECT * FROM gold_client_comparison;