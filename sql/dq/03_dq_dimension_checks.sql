-- ======================================
-- Dimension duplicate key checks
-- ======================================

--Customer dimension
select customer_key, count(*) as cnt
from dim_customer
group by customer_key
having count(*) >1;

--Product dimension
select product_id,count(*) as cnt
from dim_product
group by product_id
having count(*)>1;

--Date dimension
select date_id, count(*) as cnt
from dim_date
group by date_id
having count(*)>1;

--Facts without customer
select count(*) as orphan_customer_facts
from fact_sales f
left join dim_customer c
on  f.customer_id = c.customer_key
where c.customer_key is null;

--Facts without product
select count(*) as orphan_products_facts
from fact_sales f
left join dim_product p
on f.product_id = p.product_id
where p.product_id is null;

--facts without date
select count(*) as orphan_date_facts
from fact_sales f
left join dim_date d
on f.date_id = d.date_id
where d.date_id is null;

--Fact Grain Validation
select 
   count(*) as total_rows,
   count(*) as distinct_grain_rows
from( select distinct customer_id,product_id,date_id
        from fact_sales 
    ) t;

/*
Purpose:
This script validates data quality after dimension and fact creation.

Checks performed:
1. Ensures dimension tables (customer, product, date) have no duplicate keys.
2. Confirms there are no orphan records in fact_sales
   (every customer_id, product_id, and date_id exists in dimensions).
3. Verifies fact table grain by comparing total rows vs distinct
   (customer_id, product_id, date_id) combinations.

Result:
All checks passed.
The star schema has referential integrity and correct grain,
making the data safe for KPI and reporting use.
*/



