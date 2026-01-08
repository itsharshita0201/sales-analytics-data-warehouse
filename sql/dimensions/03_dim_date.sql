Drop table if exists dim_date;

create table dim_date as
select
    row_number() over(order by order_Date) as date_id,
    order_Date,
    EXTRACT(year from order_date) as year,
    EXTRACT(month from order_date)as month,
    TO_CHAR(order_date,'Month') as month_name,
    EXTRACT(day from order_date) as day,
    To_CHAR(order_date,'Day') as day_name,
    EXTRACT(Quarter from order_date) as Quarter
    from(
        select distinct order_date
        from staging.stg_orders
    )d;