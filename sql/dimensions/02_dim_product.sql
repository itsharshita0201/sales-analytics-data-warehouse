Drop table if exists dim_product;

create table dim_product as
select 
    row_number()over(order by category,sub_category) as product_id,
    category,
    sub_category
    from(
        select distinct
         trim(category) as category,
         trim(sub_category) as sub_category
        from staging.stg_order_details
    )t;

    --We created a logical product dimension using category and sub-category
    --The grain is one row per unique category–sub-category combination