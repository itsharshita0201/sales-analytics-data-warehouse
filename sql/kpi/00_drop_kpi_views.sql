
-- Step: Drop KPI views before fact rebuild
-- Reason: KPIs depend on fact_sales

DROP VIEW IF EXISTS kpi_customer_purchase_frequency;
DROP VIEW IF EXISTS kpi_customer_lifetime_value;
