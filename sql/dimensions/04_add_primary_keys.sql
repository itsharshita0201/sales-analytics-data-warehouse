alter table dim_customer
add constraint pk_dim_customer
primary key (customer_key);

alter table dim_product
add constraint pk_dim_product
primary key(product_id);

alter table dim_date
add constraint pk_dim_date
primary key(date_id);