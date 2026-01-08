/*Customer Sales Summary: 
grain - 1 row per Customer
metrics - total sales, total profit,total quantity,number of orders*/

create or replace view kpi_customer_summary as
select
  dc.customer_key as customer_id,
  dc.customer_name,
  dc.state,
  dc.city,
  count(distinct f.date_id) as purchase_days,
  sum(f.amount) as total_sales,
  sum(f.profit) as total_profit,
  sum(f.quantity) as total_quantity
from fact_sales_agg f
join dim_customer dc
  on f.customer_id =dc.customer_key
group by
   dc.customer_key,
   dc.customer_name,
   dc.state,
   dc.city;

   /* SELECT * FROM kpi_customer_summary
ORDER BY total_sales DESC
LIMIT 10;*/

  