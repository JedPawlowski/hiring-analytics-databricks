-- Databricks notebook source
USE hr_project;

-- COMMAND ----------

CREATE OR REPLACE TABLE dim_client AS
SELECT DISTINCT
      company_name,
      client_code
FROM silver_applications;

-- COMMAND ----------

CREATE OR REPLACE TABLE dim_recruiter AS
SELECT DISTINCT
      recruiter_at_time_of_fill as recruiter_name
FROM silver_applications;

-- COMMAND ----------

CREATE OR REPLACE TABLE dim_source AS
SELECT DISTINCT
      source_medium,
      source_name
FROM silver_applications;

-- COMMAND ----------

CREATE OR REPLACE TABLE fact_applications AS
SELECT
      application_ref,
      candidate_ref,

      -- dimensions
      company_name,
      client_code,
      recruiter_at_time_of_fill as recruiter_name,
      source_medium,
      source_name,

      -- timeline
      applied_date,
      recruiter_interview_date,
      hiring_manager_interview_date,
      offer_made_date,
      start_date,

      -- metrics
      is_hired,
      is_rejected,
      is_withdrawn,
      days_to_hire

FROM silver_applications;