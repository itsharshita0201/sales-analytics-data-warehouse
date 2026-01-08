
--Purpose: KPI-level data quality validations

--1.Missing Target check
create or replace view kpi_missing_targets as
 select 
    year,
    month,
    month_name,
    category,
    actual_sales,
    target_sales
 from kpi_sales_vs_target
 where target_sales is null;


 --2. zero sales check

 create or replace view kpi_zero_sales as
 select
    year,
    month,
    month_name,
    category,
    actual_sales,
    target_sales
 from kpi_sales_vs_target
 where actual_sales =0
  and target_sales is not null;

--3. KPI Health status
 create or replace view kpi_health_check as
 select
      year,
      month,
      month_name,
      category,
      actual_sales,
      target_sales,
      case
         when target_sales is null then 'Target_Missing'
         when actual_sales =0 then 'No_Sales'
         else 'OK'
      End as kpi_health_status
 from kpi_sales_vs_target;

 --SELECT * FROM kpi_health_check LIMIT 10;
