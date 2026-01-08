-- =====================================================
-- Data Quality Checks: Staging Layer
-- Purpose:
-- 1. Validate row counts
-- 2. Detect NULLs in critical fields
-- 3. Detect duplicate business keys
-- =====================================================

-- 1. ROw counts

select 'stg_orders' as table_name,count(*) as row_count
from staging.stg_orders
union all
select 'stg_order_details',count(*)
from staging.stg_order_details;

-- 2. Null checks : stg_orders

select count(*) as null_order_id
from staging.stg_orders
where order_id is null;

-- 3. Null checks : stg_order_details

select count(*) as null_product
from staging.stg_order_details
where category is null
  or sub_category is null;

select count(*) as null_amount
from staging.stg_order_details
where amount is null;

-- 4. Duplicate business keys
--same order appearning more than once
select order_id,
       count(*) as cnt 
from staging.stg_orders
group by order_id
having count(*) >1;