
-- KPI: Sub-category performance within each product category
-- Purpose: Identify top-performing sub-categories driving sales
-- Grain: Category + Sub-category
-- Fact Source: fact_sales_agg

create or replace view kpi_product_category_performance as
select 
       dp.category,
       dp.sub_category,
       sum(f.amount) as total_sales,
       rank() over(
           partition by dp.category
           order by sum(f.amount) desc
        ) as category_rank
from fact_sales_agg f
join dim_product dp
    on f.product_id = dp.product_id
group by
   dp.category,
   dp.sub_category; 


/*
 select * from kpi_product_category_performance
 where category_rank<=3
 order by category.category_rank;

 */