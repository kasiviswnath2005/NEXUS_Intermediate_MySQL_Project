USE nexus_intermediate;
CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT DATE_FORMAT(order_date,'%Y-%m') sales_month, COUNT(*) order_count,
       ROUND(SUM(total_amount),2) revenue, ROUND(AVG(total_amount),2) average_order_value
FROM orders WHERE order_status NOT IN ('Cancelled') GROUP BY DATE_FORMAT(order_date,'%Y-%m');

CREATE OR REPLACE VIEW vw_customer_order_summary AS
SELECT c.customer_id,c.full_name,c.email,COUNT(o.order_id) total_orders,
       COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN o.total_amount END),0) lifetime_revenue,
       MAX(o.order_date) last_order_date
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.full_name,c.email;

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT p.product_id,p.product_name,c.category_name,
       COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN oi.quantity END),0) units_sold,
       COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN oi.line_total END),0) revenue,
       COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN (oi.unit_price-oi.unit_cost)*oi.quantity-oi.discount_amount END),0) gross_profit
FROM products p JOIN categories c ON c.category_id=p.category_id
LEFT JOIN order_items oi ON oi.product_id=p.product_id LEFT JOIN orders o ON o.order_id=oi.order_id
GROUP BY p.product_id,p.product_name,c.category_name;

CREATE OR REPLACE VIEW vw_inventory_status AS
SELECT wi.warehouse_id,w.warehouse_name,wi.product_id,p.product_name,
       wi.quantity_available,wi.quantity_reserved,p.reorder_level,
       CASE WHEN wi.quantity_available<=p.reorder_level THEN 'Reorder'
            WHEN wi.quantity_available>=p.reorder_level*8 THEN 'Overstock' ELSE 'Healthy' END stock_status
FROM warehouse_inventory wi JOIN warehouses w USING(warehouse_id) JOIN products p USING(product_id);

CREATE OR REPLACE VIEW vw_delivery_performance AS
SELECT s.courier_name,COUNT(*) shipments,
       SUM(s.delivered_at IS NOT NULL AND DATE(s.delivered_at)<=s.expected_delivery_date) on_time_deliveries,
       ROUND(100*SUM(s.delivered_at IS NOT NULL AND DATE(s.delivered_at)<=s.expected_delivery_date)/NULLIF(SUM(s.delivered_at IS NOT NULL),0),2) on_time_percentage,
       ROUND(AVG(CASE WHEN s.delivered_at IS NOT NULL THEN TIMESTAMPDIFF(HOUR,s.shipped_at,s.delivered_at) END),2) avg_delivery_hours
FROM shipments s GROUP BY s.courier_name;

CREATE OR REPLACE VIEW vw_customer_lifetime_value AS
SELECT c.customer_id,c.full_name,
       ROUND(COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN o.total_amount END),0),2) gross_clv,
       ROUND(COALESCE(SUM(CASE WHEN o.order_status<>'Cancelled' THEN o.total_amount END),0)-COALESCE(SUM(r.refund_amount),0),2) net_clv
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id LEFT JOIN returns r ON r.order_id=o.order_id
GROUP BY c.customer_id,c.full_name;

CREATE OR REPLACE VIEW vw_return_analysis AS
SELECT p.product_id,p.product_name,COUNT(r.return_id) return_count,
       ROUND(SUM(r.refund_amount),2) refunds,
       ROUND(100*COUNT(r.return_id)/NULLIF(COUNT(DISTINCT oi.order_id),0),2) return_rate_percentage
FROM products p LEFT JOIN order_items oi ON oi.product_id=p.product_id
LEFT JOIN returns r ON r.order_id=oi.order_id AND r.product_id=oi.product_id
GROUP BY p.product_id,p.product_name;

CREATE OR REPLACE VIEW vw_supplier_performance AS
SELECT s.supplier_id,s.supplier_name,s.rating,COUNT(sp.product_id) supplied_products,
       ROUND(AVG(sp.supplier_price),2) average_supplier_price,
       ROUND(AVG(sp.lead_time_days),2) average_lead_time_days
FROM suppliers s LEFT JOIN supplier_products sp USING(supplier_id)
GROUP BY s.supplier_id,s.supplier_name,s.rating;

CREATE OR REPLACE VIEW vw_profitability AS
SELECT DATE_FORMAT(o.order_date,'%Y-%m') profit_month,
       ROUND(SUM(oi.line_total),2) item_revenue,
       ROUND(SUM(oi.unit_cost*oi.quantity),2) cost_of_goods,
       ROUND(SUM(oi.line_total-oi.unit_cost*oi.quantity)-SUM(s.shipping_cost),2) estimated_profit
FROM orders o JOIN order_items oi USING(order_id) LEFT JOIN shipments s USING(order_id)
WHERE o.order_status<>'Cancelled' GROUP BY DATE_FORMAT(o.order_date,'%Y-%m');

CREATE OR REPLACE VIEW vw_executive_kpis AS
SELECT COUNT(DISTINCT o.order_id) total_orders,COUNT(DISTINCT o.customer_id) purchasing_customers,
       ROUND(SUM(o.total_amount),2) total_revenue,ROUND(AVG(o.total_amount),2) average_order_value,
       ROUND(100*SUM(o.order_status='Cancelled')/COUNT(*),2) cancellation_rate_percentage,
       (SELECT ROUND(100*SUM(delivered_at IS NOT NULL AND DATE(delivered_at)<=expected_delivery_date)/NULLIF(SUM(delivered_at IS NOT NULL),0),2) FROM shipments) on_time_delivery_percentage
FROM orders o;
