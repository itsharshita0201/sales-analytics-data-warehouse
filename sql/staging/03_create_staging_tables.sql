
create schema if not exists staging;

Drop table if exists staging.stg_orders;

drop table if exists staging.stg_order_details;

drop table if exists staging.stg_sales_targets;

create table staging.stg_orders as
select 
    order_id,
    order_date,  -- already DATE
    trim(customer_name) as customer_name,
    trim(state) as state,
    trim(city) as city
from raw_orders;

create table staging.stg_order_details as
select
     order_id,
     amount:: numeric(10,2) as amount,
     profit:: numeric(10,2) as profit,
     quantity:: int as quantity,
     trim(category) as category,
     trim(sub_category) as sub_category
from raw_order_details;

create table staging.stg_sales_targets as
select 
  TO_DATE(month_of_order_date,'Mon-YY') as target_month,
  trim(category) as category,
  target::numeric(10,2) as target
from raw_sales_targets;
