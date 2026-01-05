Drop table if exists fact_sales_Agg;

create table fact_sales_agg as
select 
   customer_id,
   product_id,
   date_id,
   sum(amount) as amount,
   sum(profit) as profit,
   sum(quantity) as quantity
from fact_sales
group by customer_id, product_id, date_id;