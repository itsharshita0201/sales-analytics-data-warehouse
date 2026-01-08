
--Month-over-Month Sales Trend

create or replace view kpi_monthly_sales_trend as
select 
    d.year,
    d.month,
    d.month_name,
    sum(f.amount) as monthly_sales,

    lag(sum(f.amount)) over(
        order by d.year,d.month
    ) as mom_change,

    round(
        (

        sum(f.amount) 
         -lag(sum(f.amount)) over(
            order by d.year,d.month
         )
       )
    / nullif(
        lag(sum(f.amount)) over (
            order by d.year,d.month
        ),0
      )* 100,

      2


    ) as mom_growth_pct

    from fact_sales_agg f
    join dim_date d
        on f.date_id = d.date_id
    group by
        d.year,
        d.month,
        d.month_name
    order by
      d.year,
      d.month;

      --select * from kpi_monthly_sales_trend;