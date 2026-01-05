--fact - Dimension relationship

alter table fact_sales
add constraint fk_fact_customer
foreign key (customer_id)
references dim_customer(customer_key);

alter table fact_sales
add constraint fk_fact_product
foreign key (product_id)
references dim_product(product_id);

alter table fact_sales
add constraint fk_fact_date
foreign key(date_id)
references dim_date(date_id);