# Architecture

The project follows a medallion architecture:

* Bronze: raw ingestion and standardization
* Silver: data cleaning and transformation
* Gold: business metrics and analytics

Supports multi-client data and incremental processing using MERGE.