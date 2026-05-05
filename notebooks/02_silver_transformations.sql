-- Databricks notebook source
USE hr_project;

-- COMMAND ----------

CREATE TABLE IF NOT EXISTS silver_applications AS
SELECT
      -- identifiers
      company_name,
      client_code,
      application_ref,
      candidate_ref,
      requisition_id,

      -- job info
      job_title,
      recruiter_at_time_of_fill,

      -- numeric
      CAST(max_salary AS DOUBLE) AS max_salary,

      -- dates
      TO_DATE(application_initiated_date, 'dd/MM/yyyy') AS application_initiated_date,
      TO_DATE(applied_date, 'dd/MM/yyyy') AS applied_date,
      TO_DATE(recruiter_interview_date, 'dd/MM/yyyy') AS recruiter_interview_date,
      TO_DATE(hiring_manager_interview_date, 'dd/MM/yyyy') AS hiring_manager_interview_date,
      TO_DATE(offer_made_date, 'dd/MM/yyyy') AS offer_made_date,
      TO_DATE(offer_accepted_date, 'dd/MM/yyyy') AS offer_accepted_date,
      TO_DATE(start_date, 'dd/MM/yyyy') AS start_date,
      TO_DATE(withdrawal_date, 'dd/MM/yyyy') AS withdrawal_date,
      TO_DATE(rejection_date, 'dd/MM/yyyy') AS rejection_date,

      -- attributes
      source_medium,
      source_name,
      hired_country,

      -- flags
      CASE WHEN TO_DATE(start_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_hired,
      CASE WHEN TO_DATE(withdrawal_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_withdrawn,
      CASE WHEN TO_DATE(rejection_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_rejected,

      -- dervided metrics
      DATEDIFF(
        TO_DATE(start_date, 'dd/MM/yyyy'), 
        TO_DATE(applied_date, 'dd/MM/yyyy') 
      ) AS days_to_hire,

      ingestion_timestamp

FROM bronze_applications;

-- COMMAND ----------

SELECT client_code,
        COUNT(*)
FROM silver_applications
GROUP BY client_code;

-- COMMAND ----------

-- DBTITLE 1,Cell 3
MERGE INTO silver_applications AS target
  USING(
    SELECT
      -- identifiers
      company_name,
      client_code,
      application_ref,
      candidate_ref,
      requisition_id,

      -- job info
      job_title,
      recruiter_at_time_of_fill,

      -- numeric
      CAST(max_salary AS DOUBLE) AS max_salary,

      -- dates
      TO_DATE(application_initiated_date, 'dd/MM/yyyy') AS application_initiated_date,
      TO_DATE(applied_date, 'dd/MM/yyyy') AS applied_date,
      TO_DATE(recruiter_interview_date, 'dd/MM/yyyy') AS recruiter_interview_date,
      TO_DATE(hiring_manager_interview_date, 'dd/MM/yyyy') AS hiring_manager_interview_date,
      TO_DATE(offer_made_date, 'dd/MM/yyyy') AS offer_made_date,
      TO_DATE(offer_accepted_date, 'dd/MM/yyyy') AS offer_accepted_date,
      TO_DATE(start_date, 'dd/MM/yyyy') AS start_date,
      TO_DATE(withdrawal_date, 'dd/MM/yyyy') AS withdrawal_date,
      TO_DATE(rejection_date, 'dd/MM/yyyy') AS rejection_date,

      -- attributes
      source_medium,
      source_name,
      hired_country,

      -- flags
      CASE WHEN TO_DATE(start_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_hired,
      CASE WHEN TO_DATE(withdrawal_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_withdrawn,
      CASE WHEN TO_DATE(rejection_date, 'dd/MM/yyyy') IS NOT NULL THEN 1 ELSE 0 END AS is_rejected,

      -- dervided metrics
      DATEDIFF(
        TO_DATE(start_date, 'dd/MM/yyyy'), 
        TO_DATE(applied_date, 'dd/MM/yyyy') 
      ) AS days_to_hire,

      ingestion_timestamp

    FROM bronze_applications
    WHERE ingestion_timestamp >= current_date() - INTERVAL 1 DAY 
  ) AS source
  
  ON target.application_ref = source.application_ref

  WHEN MATCHED THEN UPDATE SET *
  WHEN NOT MATCHED THEN INSERT *

-- COMMAND ----------

SELECT client_code,
        COUNT(*)
FROM silver_applications
GROUP BY client_code;

-- COMMAND ----------

DESCRIBE silver_applications;