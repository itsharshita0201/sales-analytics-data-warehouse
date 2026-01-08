
create or replace view kpi_sales_vs_target as

   select
     d.year,
     d.month,
     d.month_name,
     dp.category,
     sum(f.amount) as actual_sales,
     sum(st.target) as target_sales
    from fact_sales_agg f
    join dim_date d  
      on f.date_id = d.date_id
    join dim_product dp
      on f.product_id = dp.product_id
left join staging.stg_sales_targets st
    on d.year = extract(year from st.target_month)
    and d.month = extract(month from st.target_month)
    and dp.category = st.category
group by 
    d.year,
    d.month,
    d.month_name,
    dp.category;

    /*
Day 5 – Step 1: Sales vs Target KPI

One row per month + category

Compares actual vs target

LEFT JOIN ensures sales still show even if target is missing
*/

