--KPI: Profit Margin


select 
    year,
    month,
    month_name,
    category,
    actual_sales,
    target_sales,
    round((actual_sales-target_sales)/nullif(actual_sales,0)*100,2) 
       as profit_margin_pct
from kpi_sales_vs_target
order by year,month,category;