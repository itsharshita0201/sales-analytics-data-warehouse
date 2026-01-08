-- Purpose: Validate raw data load completeness

select 'raw_orders' as table_name,count(*) as row_count
from raw_orders
union all
select 'raw_order_details',count(*) from raw_order_details
union all
select 'raw_sales_targets',count(*) from raw_sales_targets;

