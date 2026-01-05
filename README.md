# Sales Analytics Data Warehouse (PostgreSQL)
This project demonstrates an end-to-end sales analytics pipeline built using PostgreSQL.

Raw sales data is transformed through raw, staging, dimension, and fact layers into a structured data warehouse, following real-world analytics and data modeling principles.

The final layer focuses on business KPIs such as Sales vs Target, Variance, and Profit Margin, enabling meaningful performance analysis and reporting.

## Architecture & Data Flow
Analytics_Project/
│
├── sql/
│ ├── raw/
│ ├── staging/
│ ├── dimensions/
│ ├── facts/
│ └── kpi/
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
* Removes obvious data quality issues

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

### KPI Layer

Business-facing SQL views designed for reporting.

Examples:
* Sales vs Target
* Variance analysis
* KPI flags (Met Target / Missed Target / No Target)
* Profit margin calculations

These KPIs are implemented using SQL views for easy consumption by:
- BI tools (Power BI, Tableau)
- Excel
- Reporting dashboards

## Tools & Technology

* Database: PostgreSQL
* Language: SQL
* Version Control: Git & GitHub

## Design Concepts

* Star Schema
* Fact & Dimension modeling
* Transactional vs Aggregated Facts
* Analytical SQL
* KPI-driven reporting