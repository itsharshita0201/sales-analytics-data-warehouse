
--Sales vs Target with KPI Flag

create or replace view kpi_sales_vs_target_final as
select 
   year,
   month,
   month_name,
   category,
   actual_sales,
   target_sales,
   actual_sales - target_sales as variance,
   case 
       when target_sales is null then 'No Target'
       when actual_sales >= target_sales Then 'Met Target'
       else 'Missed Target'
    end as kpi_flag
from kpi_sales_vs_target
order by year, month, category;