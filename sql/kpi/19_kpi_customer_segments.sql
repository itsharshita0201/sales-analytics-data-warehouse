--Customer Frequency Analysis
--(how often customers purchase)

create or replace view kpi_customer_segments as
select
   customer_id,
   customer_name,
   purchase_days,
   total_sales,
   case 
     when purchase_days >= 10 then 'High Frequency'
     when purchase_days between 5 and 9 then 'Medium Frequency'
     else 'Low Frequency'
    end as customer_segment

from kpi_customer_summary;

/*
select customer_segment , count(*)
from kpi_customer_segments
group by customer_segment;
*/


