--top revenue generating customers

create or replace view kpi_top_customers as
select 
   customer_id,
   customer_name,
   state,
   city,
   total_sales,
   total_profit,
   rank() over(order by total_sales desc) as customer_rank
from kpi_customer_summary;

/* 
select * from kpi_top_customers
where customer_rank <= 10; 
*/