-- Dimension table - Customer
--Grain: 1 row per customer

Drop Table if exists dim_customer;

create table dim_customer as
select 
   row_number() over() as customer_key,
   customer_name,
   state,
   city
   from (
    select distinct customer_name,
    state,
    city
    from staging.stg_orders
   )t;