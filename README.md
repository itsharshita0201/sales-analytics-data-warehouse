# End-to-End SQL Analytics Pipeline (PostgreSQL)

This project builds a **complete analytics pipeline** using SQL and PostgreSQL.

We start from **raw CSV files**, clean and transform the data step by step, model it into **facts and dimensions**, generate **business KPIs**, and finally run **data quality checks** to validate everything.

This mirrors how real analytics teams build reliable, production-ready data systems.


## Architecture & Data Flow
Analytics_Project/
│
├── data/
│   └── raw/                 # Source CSV files
│
├── sql/
│   ├── raw/                 # Raw table creation & data load
│   ├── staging/             # Data cleaning & standardization
│   ├── dimensions/          # Dimension tables
│   ├── facts/               # Fact tables & aggregates
│   ├── dq/                  # Data quality checks
│   ├── kpi/                 # Business KPI views
│   └── run_pipeline.sql     # End-to-end pipeline execution
│
├── README.md

## Data Layers

### Raw Layer
* Stores data exactly as received from source files
* No transformations applied
* Used only for traceability and debugging

### Staging Layer

* Cleans raw data
* Standardizes formats (dates, strings, numbers)
* Prepare data for modeling

### Dimension Layer
Contains descriptive tables such as:
dim_date
dim_product
dim_customer

Used for slicing, filtering, and grouping analysis.

### Fact Layer
Stores measurable business events.
Includes:
* Transactional fact table (row-level sales data)
* Aggregated fact table (summarized sales for analytics)

### Data Quality(DQ) Checks
 Data quality is validated at multiple stages:
  * Raw row count validation
  * Staging null checks
  * Dimension key validation
  * Orphan record checks
  * KPI regression checks
  * Negative profit monitoring

These checks ensure KPIs are built on trusted data.

### KPI Layer (Business Views)

- Create business metrics as SQL views
- Keep KPIs reproducible and queryable

Examples:
* Sales vs Target
* Variance analysis
* KPI flags (Met Target / Missed Target / No Target)
* Profit margin calculations

These KPIs are implemented using SQL views for easy consumption by:
- BI tools (Power BI, Tableau)
- Excel
- Reporting dashboards

## How to Run the Full Pipeline

\cd D:/Analytics_Project/sql
\i run_pipeline.sql


## Tools & Technology

* Database: PostgreSQL
* Language: SQL
* Version Control: Git & GitHub

## Design Concepts

* Analytics data modeling (Star Schema)
* Fact & Dimension design
* Transactional vs Aggregated Facts
* Data quality validation
* KPI-driven reporting
* DE-style pipeline execution

