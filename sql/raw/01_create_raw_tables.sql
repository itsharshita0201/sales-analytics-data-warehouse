
--Raw Orders 

CREATE SCHEMA IF NOT EXISTS raw;

create table raw_orders(
    order_id Text,
    order_date DATE,
    customer_name Text,
    state Text,
    city Text
);

-- Raw Order details

create table raw_order_details(
    order_id text,
    amount numeric,
    profit numeric,
    quantity integer,
    category text,
    sub_category text

);

--Raw sales targets(monthly targets)
create table raw_sales_targets(
    month_of_order_date Text,
    category Text,
    target numeric
);