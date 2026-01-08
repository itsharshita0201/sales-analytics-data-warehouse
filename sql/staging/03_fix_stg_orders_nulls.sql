-- =====================================================
-- Fix staging orders: remove records with NULL order_id
-- Reason: order_id is mandatory business key
-- =====================================================

Delete from staging.stg_orders
where order_id is null;

select count(*) from staging.stg_orders;