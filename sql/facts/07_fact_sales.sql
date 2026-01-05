--Facts

--Grain: 1 row = 1 order line item

--Source of grain: staging.stg_order_details

--Dimensions already built and clean:

--dim_customer

--dim_product

--dim_date

Drop table if exists fact_sales;

create table fact_sales as
select 
   o.order_id,
   dc.customer_key AS customer_id,
   dp.product_id,
   dd.date_id,
   od.amount,
   od.profit,
   od.quantity
from   staging.stg_orders o
join   staging.stg_order_details od
   on o.order_id = od.order_id
join dim_customer dc
   on dc.customer_name = o.customer_name
   and dc.state = o.state
   and dc.city = o.city
join dim_product dp
   on dp.category = od.category
   and dp.sub_category = od.sub_category
join dim_date dd
   on dd.order_date = o.order_date;

ALTER TABLE fact_sales
ADD COLUMN fact_id BIGSERIAL PRIMARY KEY;


