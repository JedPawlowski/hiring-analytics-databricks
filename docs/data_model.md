# Data Model

The project uses a star schema.

## Fact Table

* fact_applications

## Dimensions

* dim_client
* dim_recruiter
* dim_source

The fact table stores application-level metrics, while dimensions provide filtering and grouping capabilities.