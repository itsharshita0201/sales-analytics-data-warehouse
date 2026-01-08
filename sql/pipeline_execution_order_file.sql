-- =====================================================
-- SALES ANALYTICS PIPELINE
-- End-to-End DE Style Execution ORDER
-- =====================================================

-- =====================================================
-- 1️. RAW LAYER
-- =====================================================
\i sql/raw/01_create_raw_tables.sql
\i sql/raw/02_copy_raw_data.sql


-- =====================================================
-- 2️. STAGING LAYER
-- =====================================================
\i sql/staging/03_create_staging_tables.sql
\i sql/staging/03_fix_stg_orders_nulls.sql


-- =====================================================
-- 3️. DIMENSION LAYER
-- =====================================================
\i sql/dimensions/01_dim_customer.sql
\i sql/dimensions/02_dim_product.sql
\i sql/dimensions/03_dim_date.sql
\i sql/dimensions/04_add_primary_keys.sql


-- =====================================================
-- 4️. FACT LAYER (INITIAL BUILD)
-- =====================================================
\i sql/facts/07_fact_sales.sql
\i sql/facts/07b_fact_sales_agg.sql


-- =====================================================
-- 5️. DATA QUALITY CHECKS (PRE-REBUILD)
-- =====================================================
\i sql/dq/01_dq_raw_row_counts.sql
\i sql/dq/02_dq_staging_checks.sql
\i sql/dq/03_dq_dimension_checks.sql


-- =====================================================
-- 6️. FACT REBUILD (POST-DQ)
-- =====================================================
\i sql/facts/01_rebuild_fact_sales.sql
\i sql/facts/02_rebuild_fact_sales_agg.sql


-- =====================================================
-- 7️. FACT CONSTRAINTS & INDEXES
-- =====================================================
\i sql/facts/08_constraints_fact_sales.sql
\i sql/facts/09_indexes_fact_sales.sql


-- =====================================================
-- 8️. KPI LAYER
-- =====================================================
\i sql/kpi/00_drop_all_kpi_views.sql
\i sql/kpi/00_run_all_kpi.sql


-- =====================================================
-- 9️. KPI REGRESSION & MONITORING
-- =====================================================
\i sql/dq/04_dq_kpi_regression_checks.sql
\i sql/dq/05_dq_negative_profit_monitor.sql


