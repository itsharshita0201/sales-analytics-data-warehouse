
--Top-N Categories per Month (Ranking KPI)

create or replace view kpi_top_categories as
select 
   year,
   month,
   month_name,
   category,
   category_sales,
   rank() over(
     partition by year, month
     order by category_sales desc
   ) as category_rank
   from kpi_category_contribution
   order by 
      year,
      month, 
      category_rank;

      --select * from kpi_top_categories;

    /*select * from kpi_top_categories
    where category_rank <=2;*/