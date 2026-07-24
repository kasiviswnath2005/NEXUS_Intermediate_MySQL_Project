USE nexus_intermediate;
-- Run before and after reviewing indexes.
EXPLAIN ANALYZE
SELECT customer_id,order_date,total_amount FROM orders
WHERE customer_id=125 AND order_status='Delivered'
ORDER BY order_date DESC;

-- Sargable date filter: allows idx_orders_date_total to be considered.
EXPLAIN ANALYZE
SELECT COUNT(*),SUM(total_amount) FROM orders
WHERE order_date>='2026-01-01' AND order_date<'2027-01-01';

-- Avoid this slower non-sargable form on large tables:
-- WHERE YEAR(order_date)=2026

EXPLAIN ANALYZE
SELECT product_id,SUM(quantity) units
FROM order_items GROUP BY product_id ORDER BY units DESC LIMIT 20;

-- Refresh optimizer statistics after a very large data load.
ANALYZE TABLE orders,order_items,payments,warehouse_inventory,shipments;
