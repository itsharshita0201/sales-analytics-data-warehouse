create index if not exists idx_fact_customer
on fact_sales(customer_id);

create index if not exists idx_fact_product
on fact_sales(product_id);

create index if not exists idx_fact_date
on fact_sales(date_id);s