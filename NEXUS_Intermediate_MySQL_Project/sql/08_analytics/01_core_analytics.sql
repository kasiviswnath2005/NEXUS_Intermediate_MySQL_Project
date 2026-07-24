USE nexus_intermediate;
-- RFM segmentation
WITH customer_rfm AS (
 SELECT customer_id,DATEDIFF(CURDATE(),MAX(order_date)) recency_days,
        COUNT(*) frequency,ROUND(SUM(total_amount),2) monetary
 FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id
)
SELECT *,CASE WHEN recency_days<=90 AND frequency>=5 AND monetary>=30000 THEN 'Champions'
              WHEN recency_days<=180 AND frequency>=3 THEN 'Loyal'
              WHEN recency_days>365 THEN 'At Risk' ELSE 'Regular' END segment
FROM customer_rfm;

-- Product pairs frequently bought together
SELECT a.product_id product_a,b.product_id product_b,COUNT(*) together_count
FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id
GROUP BY a.product_id,b.product_id HAVING COUNT(*)>=3 ORDER BY together_count DESC LIMIT 20;

-- Basic churn-risk customers
SELECT c.customer_id,c.full_name,MAX(o.order_date) last_order,
       DATEDIFF(CURDATE(),MAX(o.order_date)) inactive_days,
       CASE WHEN DATEDIFF(CURDATE(),MAX(o.order_date))>365 THEN 'High'
            WHEN DATEDIFF(CURDATE(),MAX(o.order_date))>180 THEN 'Medium' ELSE 'Low' END churn_risk
FROM customers c JOIN orders o USING(customer_id) GROUP BY c.customer_id,c.full_name;

-- Basic fraud indicators
SELECT p.payment_id,p.order_id,o.customer_id,p.amount,p.payment_status,
       JSON_EXTRACT(p.risk_details,'$.ip_risk') ip_risk,
       CASE WHEN p.amount>50000 THEN 'High-value payment'
            WHEN p.payment_status='Failed' THEN 'Failed payment'
            WHEN JSON_EXTRACT(p.risk_details,'$.ip_risk')>=85 THEN 'High IP risk'
            ELSE 'Normal' END risk_reason
FROM payments p JOIN orders o USING(order_id)
WHERE p.amount>50000 OR p.payment_status='Failed' OR JSON_EXTRACT(p.risk_details,'$.ip_risk')>=85;

-- Inventory reorder recommendation
SELECT warehouse_name,product_name,quantity_available,reorder_level,
       GREATEST(reorder_level*4-quantity_available,0) recommended_reorder_quantity
FROM vw_inventory_status WHERE stock_status='Reorder';
