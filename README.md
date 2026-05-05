# Hiring Analytics Pipeline (Databricks)

## Overview

This project implements a multi-client hiring analytics pipeline using Databricks and a medallion architecture (Bronze → Silver → Gold).

It processes HR application data and produces business-ready insights such as hiring funnel metrics, conversion rates, and recruiter performance.

---

## Features

* Multi-client data processing (C1–C4)
* Incremental ingestion using MERGE
* Data quality validation layer
* Star schema (fact + dimensions)
* Hiring funnel analytics

---

## Architecture

Raw HR Data → Bronze → Silver → Gold → Analytics

* **Bronze**: Raw ingestion and standardization
* **Silver**: Data cleaning and transformation
* **Gold**: Business metrics and analytics
* **Data Quality**: Validation and checks

---

## Data Model

* **Fact Table**: fact_applications
* **Dimensions**: dim_client, dim_recruiter, dim_source

---

## Tech Stack

* Databricks SQL
* Delta Lake

---

## What Makes This Project Strong

* Handles messy real-world HR data
* Supports multi-client architecture
* Uses incremental processing (MERGE)
* Includes data quality validation
* Implements star schema for BI
  
