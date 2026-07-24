USE nexus_intermediate;
SELECT 'tables' item,COUNT(*) count_value FROM information_schema.tables WHERE table_schema='nexus_intermediate' AND table_type='BASE TABLE'
UNION ALL SELECT 'views',COUNT(*) FROM information_schema.views WHERE table_schema='nexus_intermediate'
UNION ALL SELECT 'customers',COUNT(*) FROM customers
UNION ALL SELECT 'products',COUNT(*) FROM products
UNION ALL SELECT 'orders',COUNT(*) FROM orders
UNION ALL SELECT 'order_items',COUNT(*) FROM order_items
UNION ALL SELECT 'all_business_rows',
 (SELECT COUNT(*) FROM customers)+(SELECT COUNT(*) FROM customer_addresses)+(SELECT COUNT(*) FROM customer_sessions)+
 (SELECT COUNT(*) FROM categories)+(SELECT COUNT(*) FROM suppliers)+(SELECT COUNT(*) FROM products)+
 (SELECT COUNT(*) FROM supplier_products)+(SELECT COUNT(*) FROM warehouses)+(SELECT COUNT(*) FROM warehouse_inventory)+
 (SELECT COUNT(*) FROM inventory_movements)+(SELECT COUNT(*) FROM promotions)+(SELECT COUNT(*) FROM orders)+
 (SELECT COUNT(*) FROM order_items)+(SELECT COUNT(*) FROM payments)+(SELECT COUNT(*) FROM shipments)+
 (SELECT COUNT(*) FROM shipment_tracking)+(SELECT COUNT(*) FROM returns)+(SELECT COUNT(*) FROM product_reviews);

SELECT table_name,engine FROM information_schema.tables
WHERE table_schema='nexus_intermediate' AND table_type='BASE TABLE' AND engine<>'InnoDB';
