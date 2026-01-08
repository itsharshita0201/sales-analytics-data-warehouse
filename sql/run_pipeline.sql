-- =====================================================
-- SALES ANALYTICS PIPELINE
-- End-to-End DE Style Execution
-- =====================================================

-- =====================================================
-- 1️. RAW LAYER
-- =====================================================
\i raw/01_create_raw_tables.sql
\i raw/02_copy_raw_data.sql


-- =====================================================
-- 2️. STAGING LAYER
-- =====================================================
\i staging/03_create_staging_tables.sql
\i staging/03_fix_stg_orders_nulls.sql


-- =====================================================
-- 3️. DIMENSION LAYER
-- =====================================================
\i dimensions/01_dim_customer.sql
\i dimensions/02_dim_product.sql
\i dimensions/03_dim_date.sql
\i dimensions/04_add_primary_keys.sql


-- =====================================================
-- 4️. FACT LAYER (INITIAL BUILD)
-- =====================================================
\i facts/07_fact_sales.sql
\i facts/07b_fact_sales_agg.sql


-- =====================================================
-- 5️. DATA QUALITY CHECKS (PRE-REBUILD)
-- =====================================================
\i dq/01_dq_raw_row_counts.sql
\i dq/02_dq_staging_checks.sql
\i dq/03_dq_dimension_checks.sql


-- =====================================================
-- 6️. FACT REBUILD (POST-DQ)
-- =====================================================
\i facts/01_rebuild_fact_sales.sql
\i facts/02_rebuild_fact_sales_agg.sql


-- =====================================================
-- 7️. FACT CONSTRAINTS & INDEXES
-- =====================================================
\i facts/08_constraints_fact_sales.sql
\i facts/09_indexes_fact_sales.sql


-- =====================================================
-- 8️. KPI LAYER
-- =====================================================
\i kpi/00_drop_all_kpi_views.sql
\i kpi/00_run_all_kpi.sql


-- =====================================================
-- 9️. KPI REGRESSION & MONITORING
-- =====================================================
\i dq/04_dq_kpi_regression_checks.sql
\i dq/05_dq_negative_profit_monitor.sql


-- =====================================================
-- PIPELINE EXECUTION COMPLETE
-- =====================================================

--Step 1: Change directory inside psql
--\cd D:/Analytics_Project/sql

--Step 2: Run pipeline
 --\i run_pipeline.sql