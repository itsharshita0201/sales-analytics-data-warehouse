create or replace view kpi_category_contribution as
select 
   d.year,
   d.month,
   d.month_name,
   dp.category,
   sum(f.amount) as category_sales,

   sum( sum(f.amount)) over(
      partition by d.year, d.month

   ) as total_monthly_sales,

   round(
    sum(f.amount)
    / nullif(
        sum(sum(f.amount)) over(
            partition by d.year, d.month
        ),0
    )* 100,
    2
   ) as contribution_pct

from fact_sales_agg f
join dim_date d
    on f.date_id = d.date_id
join dim_product dp
    on f.product_id = dp.product_id
group by
   d.year,
   d.month,
   d.month_name,
   dp.category
order by
   d.year,
   d.month,
   contribution_pct desc;

      