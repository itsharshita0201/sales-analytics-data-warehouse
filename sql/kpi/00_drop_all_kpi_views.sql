-- Drop all KPI views before rebuilding aggregated facts
-- This preserves pipeline order: Facts → KPIs

-- Highest-level customer KPIs
Drop view if exists kpi_customer_lifetime_value;
Drop view if exists kpi_customer_purchase_frequency;
Drop view if exists kpi_customer_segments;
Drop view if exists kpi_top_customers;
Drop view if exists kpi_customer_summary;

-- Category & product KPIs
Drop view if exists kpi_top_categories;
Drop view if exists kpi_category_contribution;
Drop view if exists kpi_product_category_performance;

-- Time-based KPIs
Drop view if exists kpi_monthly_sales_trend;

-- Sales vs Target dependent KPIs (children FIRST)
Drop view if exists kpi_zero_sales;
Drop view if exists kpi_health_check;
Drop view if exists kpi_missing_targets;

-- Sales vs Target chain
Drop view if exists kpi_sales_vs_target_final;
Drop view if exists kpi_profit_margin;
Drop view if exists kpi_sales_vs_target;

-- Data quality KPIs
DROP VIEW IF EXISTS kpi_data_quality_checks;

-- =====================================================
-- End of KPI cleanup
-- =====================================================