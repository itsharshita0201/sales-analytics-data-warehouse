-- =====================================================
-- Step 5: KPI Regression Validation Checks
-- Purpose: Ensure KPI outputs remain consistent
-- after fact table rebuild and DQ fixes
-- =====================================================

-- 1. Fact grain validation
-- One row per customer-product-date

select 
  count(*) as total_rows,
  count(Distinct customer_id||'-'||product||'-'||date_id) as distinct_grain_rows
from fact_sales;

-- 2️. Monthly sales totals (trend sanity check)

select 
   d.year,
   d.month,
   d.month_name
   sum(f.amount) as monthly_sales
from fact_sales f
join dim_date d
  on f.date_id = d.date_id
group by d.year,d.month,d.month_name
order by d.year,d.month;

-- 3️. KPI completeness check
-- Ensure no NULLs in critical KPI columns

select  
   count(*) as rows_with_missing_values
from kpi_sales_vs_target_final
where actual_sales is nULL
    or category  is nULL
    or year is nULL
    or month is null;

-- 4️. Sanity checks
-- No negative sales or profit

select
   count(*) as negative_sales_rows
from fact_sales
where amount<0;

select 
   count(*) as negative_profit_rows
from fact_sales
where profit <0;