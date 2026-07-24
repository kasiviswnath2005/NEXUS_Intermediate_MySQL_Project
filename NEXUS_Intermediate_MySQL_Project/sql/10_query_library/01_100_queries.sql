USE nexus_intermediate;


-- Query 001 | Beginner | List active customers
-- Explanation: Filters customers by status.
SELECT customer_id,full_name,email FROM customers WHERE customer_status='Active' LIMIT 50;


-- Query 002 | Beginner | List products by price
-- Explanation: Sorts products from highest to lowest price.
SELECT product_id,product_name,selling_price FROM products ORDER BY selling_price DESC LIMIT 20;


-- Query 003 | Beginner | Count customers
-- Explanation: Counts all customer records.
SELECT COUNT(*) AS total_customers FROM customers;


-- Query 004 | Beginner | Average product price
-- Explanation: Calculates the average selling price.
SELECT ROUND(AVG(selling_price),2) AS average_price FROM products;


-- Query 005 | Beginner | Products in one category
-- Explanation: Filters products belonging to a selected category.
SELECT product_name FROM products WHERE category_id=1;


-- Query 006 | Beginner | Orders in a date range
-- Explanation: Uses a sargable date range.
SELECT order_id,order_date,total_amount FROM orders WHERE order_date>='2026-01-01' AND order_date<'2026-02-01';


-- Query 007 | Beginner | Successful payments
-- Explanation: Returns completed payments.
SELECT payment_id,order_id,amount FROM payments WHERE payment_status='Successful';


-- Query 008 | Beginner | Low stock rows
-- Explanation: Finds inventory rows with low available stock.
SELECT * FROM warehouse_inventory WHERE quantity_available<25;


-- Query 009 | Beginner | Delivered orders count
-- Explanation: Counts delivered orders.
SELECT COUNT(*) delivered_orders FROM orders WHERE order_status='Delivered';


-- Query 010 | Beginner | Revenue total
-- Explanation: Adds non-cancelled order totals.
SELECT ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled';


-- Query 011 | Beginner | Distinct customer cities
-- Explanation: Returns unique customer cities.
SELECT DISTINCT city FROM customer_addresses ORDER BY city;


-- Query 012 | Beginner | Top rated products
-- Explanation: Aggregates product ratings.
SELECT product_id,ROUND(AVG(rating),2) avg_rating FROM product_reviews GROUP BY product_id ORDER BY avg_rating DESC LIMIT 10;


-- Query 013 | Beginner | Orders by status
-- Explanation: Groups orders by operational status.
SELECT order_status,COUNT(*) order_count FROM orders GROUP BY order_status;


-- Query 014 | Beginner | Products by brand
-- Explanation: Counts products per brand.
SELECT brand,COUNT(*) product_count FROM products GROUP BY brand ORDER BY product_count DESC;


-- Query 015 | Beginner | Customers registered monthly
-- Explanation: Builds a monthly registration trend.
SELECT DATE_FORMAT(registration_date,'%Y-%m') month,COUNT(*) registrations FROM customers GROUP BY month ORDER BY month;


-- Query 016 | Beginner | Return reasons
-- Explanation: Shows common return reasons.
SELECT reason,COUNT(*) return_count FROM returns GROUP BY reason ORDER BY return_count DESC;


-- Query 017 | Beginner | Payment methods
-- Explanation: Counts payment-method usage.
SELECT payment_method,COUNT(*) usage_count FROM payments GROUP BY payment_method;


-- Query 018 | Beginner | Warehouses by capacity
-- Explanation: Ranks warehouse capacity.
SELECT warehouse_name,capacity_units FROM warehouses ORDER BY capacity_units DESC;


-- Query 019 | Beginner | High value orders
-- Explanation: Filters high-value orders.
SELECT order_id,customer_id,total_amount FROM orders WHERE total_amount>10000 ORDER BY total_amount DESC;


-- Query 020 | Beginner | Failed payments with reason
-- Explanation: Displays failed-payment reasons.
SELECT order_id,amount,failure_reason FROM payments WHERE payment_status='Failed';


-- Query 021 | Beginner | Promotion list
-- Explanation: Returns active promotions.
SELECT promo_code,discount_type,discount_value FROM promotions WHERE active=TRUE;


-- Query 022 | Beginner | Reviews with poor rating
-- Explanation: Filters dissatisfied reviews.
SELECT product_id,rating,review_text FROM product_reviews WHERE rating<=2;


-- Query 023 | Beginner | Inventory total per product
-- Explanation: Sums stock across warehouses.
SELECT product_id,SUM(quantity_available) total_stock FROM warehouse_inventory GROUP BY product_id;


-- Query 024 | Beginner | Average order value
-- Explanation: Calculates average order value.
SELECT ROUND(AVG(total_amount),2) average_order_value FROM orders WHERE order_status<>'Cancelled';


-- Query 025 | Beginner | Orders from mobile app
-- Explanation: Counts orders from the app channel.
SELECT COUNT(*) mobile_orders FROM orders WHERE channel='Mobile App';


-- Query 026 | Intermediate | Orders with customer names
-- Explanation: Demonstrates an INNER JOIN.
SELECT o.order_id,c.full_name,o.order_date,o.total_amount FROM orders o JOIN customers c USING(customer_id) LIMIT 100;


-- Query 027 | Intermediate | Products with categories
-- Explanation: Combines product and category data.
SELECT p.product_name,c.category_name,p.selling_price FROM products p JOIN categories c USING(category_id);


-- Query 028 | Intermediate | Customers without orders
-- Explanation: Uses LEFT JOIN to find missing related rows.
SELECT c.customer_id,c.full_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;


-- Query 029 | Intermediate | Products never returned
-- Explanation: Uses NOT EXISTS.
SELECT p.product_id,p.product_name FROM products p WHERE NOT EXISTS(SELECT 1 FROM returns r WHERE r.product_id=p.product_id);


-- Query 030 | Intermediate | Customers with failed payments
-- Explanation: Joins three transactional tables.
SELECT DISTINCT c.customer_id,c.full_name FROM customers c JOIN orders o USING(customer_id) JOIN payments p USING(order_id) WHERE p.payment_status='Failed';


-- Query 031 | Intermediate | Order detail report
-- Explanation: Builds a detailed sales report.
SELECT o.order_id,c.full_name,p.product_name,oi.quantity,oi.line_total FROM orders o JOIN customers c USING(customer_id) JOIN order_items oi USING(order_id) JOIN products p USING(product_id);


-- Query 032 | Intermediate | Category revenue
-- Explanation: Measures revenue by product category.
SELECT c.category_name,ROUND(SUM(oi.line_total),2) revenue FROM categories c JOIN products p USING(category_id) JOIN order_items oi USING(product_id) JOIN orders o USING(order_id) WHERE o.order_status<>'Cancelled' GROUP BY c.category_id,c.category_name ORDER BY revenue DESC;


-- Query 033 | Intermediate | Customer order frequency
-- Explanation: Counts orders per customer.
SELECT c.customer_id,c.full_name,COUNT(o.order_id) orders FROM customers c LEFT JOIN orders o USING(customer_id) GROUP BY c.customer_id,c.full_name ORDER BY orders DESC;


-- Query 034 | Intermediate | Products above category average price
-- Explanation: Uses a correlated subquery.
SELECT p.product_id,p.product_name,p.selling_price FROM products p WHERE p.selling_price>(SELECT AVG(p2.selling_price) FROM products p2 WHERE p2.category_id=p.category_id);


-- Query 035 | Intermediate | Preferred supplier report
-- Explanation: Links products to preferred suppliers.
SELECT p.product_name,s.supplier_name,sp.supplier_price FROM supplier_products sp JOIN products p USING(product_id) JOIN suppliers s USING(supplier_id) WHERE sp.preferred_supplier=TRUE;


-- Query 036 | Intermediate | Warehouse stock value
-- Explanation: Values inventory at cost.
SELECT w.warehouse_name,ROUND(SUM(wi.quantity_available*p.unit_cost),2) stock_value FROM warehouse_inventory wi JOIN warehouses w USING(warehouse_id) JOIN products p USING(product_id) GROUP BY w.warehouse_id,w.warehouse_name;


-- Query 037 | Intermediate | Late deliveries
-- Explanation: Finds shipments delivered after promise date.
SELECT shipment_id,order_id,expected_delivery_date,DATE(delivered_at) delivered_date FROM shipments WHERE delivered_at IS NOT NULL AND DATE(delivered_at)>expected_delivery_date;


-- Query 038 | Intermediate | Customer return rate
-- Explanation: Calculates return rate per customer.
SELECT o.customer_id,COUNT(DISTINCT r.return_id) returns_count,COUNT(DISTINCT o.order_id) orders_count,ROUND(100*COUNT(DISTINCT r.return_id)/COUNT(DISTINCT o.order_id),2) return_rate FROM orders o LEFT JOIN returns r USING(order_id) GROUP BY o.customer_id HAVING returns_count>0;


-- Query 039 | Intermediate | Monthly revenue
-- Explanation: Creates a time-series revenue report.
SELECT DATE_FORMAT(order_date,'%Y-%m') month,ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month ORDER BY month;


-- Query 040 | Intermediate | Monthly profit
-- Explanation: Uses the profitability view.
SELECT * FROM vw_profitability ORDER BY profit_month;


-- Query 041 | Intermediate | Promotion performance
-- Explanation: Compares promotional usage and revenue.
SELECT pr.promo_code,COUNT(o.order_id) uses,ROUND(SUM(o.total_amount),2) revenue FROM promotions pr LEFT JOIN orders o USING(promotion_id) GROUP BY pr.promotion_id,pr.promo_code;


-- Query 042 | Intermediate | Repeat customers
-- Explanation: Finds customers with repeated purchases.
SELECT customer_id,COUNT(*) orders FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id HAVING COUNT(*)>=2;


-- Query 043 | Intermediate | Conversion rate by source
-- Explanation: Measures marketing conversion.
SELECT traffic_source,COUNT(*) sessions,SUM(converted) conversions,ROUND(100*SUM(converted)/COUNT(*),2) conversion_rate FROM customer_sessions GROUP BY traffic_source;


-- Query 044 | Intermediate | Stock status using CASE
-- Explanation: Demonstrates CASE classification.
SELECT warehouse_id,product_id,quantity_available,CASE WHEN quantity_available<25 THEN 'Low' WHEN quantity_available>300 THEN 'High' ELSE 'Normal' END stock_band FROM warehouse_inventory;


-- Query 045 | Intermediate | Orders with promotion or none
-- Explanation: Uses COALESCE for missing promotions.
SELECT o.order_id,COALESCE(p.promo_code,'No Promotion') promotion,o.total_amount FROM orders o LEFT JOIN promotions p USING(promotion_id);


-- Query 046 | Intermediate | Supplier price comparison
-- Explanation: Compares multiple suppliers.
SELECT product_id,MIN(supplier_price) lowest_price,MAX(supplier_price) highest_price FROM supplier_products GROUP BY product_id HAVING COUNT(*)>1;


-- Query 047 | Intermediate | Average rating and sales
-- Explanation: Combines feedback and sales.
SELECT p.product_name,ROUND(AVG(r.rating),2) avg_rating,SUM(oi.quantity) units FROM products p LEFT JOIN product_reviews r USING(product_id) LEFT JOIN order_items oi USING(product_id) GROUP BY p.product_id,p.product_name;


-- Query 048 | Intermediate | Delivered orders without reviews
-- Explanation: Finds opportunities to request reviews.
SELECT DISTINCT o.order_id FROM orders o JOIN order_items oi USING(order_id) WHERE o.order_status='Delivered' AND NOT EXISTS(SELECT 1 FROM product_reviews r WHERE r.order_id=oi.order_id AND r.product_id=oi.product_id);


-- Query 049 | Intermediate | Customers using both channels
-- Explanation: Uses HAVING with distinct counts.
SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(DISTINCT channel)=2;


-- Query 050 | Intermediate | Cities with high revenue
-- Explanation: Aggregates revenue geographically.
SELECT a.city,ROUND(SUM(o.total_amount),2) revenue FROM orders o JOIN customer_addresses a ON a.address_id=o.shipping_address_id WHERE o.order_status<>'Cancelled' GROUP BY a.city HAVING revenue>100000 ORDER BY revenue DESC;


-- Query 051 | Intermediate | Return refund total
-- Explanation: Tracks refund costs over time.
SELECT DATE_FORMAT(return_date,'%Y-%m') month,ROUND(SUM(refund_amount),2) refunds FROM returns GROUP BY month;


-- Query 052 | Intermediate | First order date
-- Explanation: Finds first purchase dates.
SELECT customer_id,MIN(order_date) first_order_date FROM orders GROUP BY customer_id;


-- Query 053 | Intermediate | Latest order per customer using correlated query
-- Explanation: Returns each customer latest order.
SELECT o.* FROM orders o WHERE order_date=(SELECT MAX(o2.order_date) FROM orders o2 WHERE o2.customer_id=o.customer_id);


-- Query 054 | Intermediate | Product margin percentage
-- Explanation: Calculates gross product margin.
SELECT product_name,ROUND(100*(selling_price-unit_cost)/selling_price,2) margin_pct FROM products ORDER BY margin_pct DESC;


-- Query 055 | Intermediate | Order payment mismatch
-- Explanation: Checks financial data quality.
SELECT o.order_id,o.total_amount,SUM(p.amount) paid FROM orders o JOIN payments p USING(order_id) WHERE p.payment_status='Successful' GROUP BY o.order_id,o.total_amount HAVING ABS(o.total_amount-paid)>0.01;


-- Query 056 | Intermediate | Duplicate-address signal
-- Explanation: Creates a simple fraud signal.
SELECT address_line1,postal_code,COUNT(DISTINCT customer_id) customers FROM customer_addresses GROUP BY address_line1,postal_code HAVING customers>1;


-- Query 057 | Intermediate | Products with JSON color
-- Explanation: Queries a JSON attribute.
SELECT product_id,product_name,JSON_UNQUOTE(JSON_EXTRACT(attributes,'$.color')) color FROM products WHERE JSON_EXTRACT(attributes,'$.color')='"Black"';


-- Query 058 | Intermediate | Customer preference language
-- Explanation: Aggregates a JSON field.
SELECT JSON_UNQUOTE(JSON_EXTRACT(preferences,'$.language')) language,COUNT(*) customers FROM customers GROUP BY language;


-- Query 059 | Intermediate | Temporary top products table
-- Explanation: Demonstrates a temporary table.
CREATE TEMPORARY TABLE temp_top_products AS SELECT product_id,SUM(quantity) units FROM order_items GROUP BY product_id ORDER BY units DESC LIMIT 50; SELECT * FROM temp_top_products;


-- Query 060 | Intermediate | Self join category hierarchy
-- Explanation: Uses a self join for hierarchy.
SELECT child.category_name child_category,parent.category_name parent_category FROM categories child LEFT JOIN categories parent ON child.parent_category_id=parent.category_id;


-- Query 061 | Advanced | Rank products by revenue
-- Explanation: Uses DENSE_RANK.
WITH x AS(SELECT product_id,SUM(line_total) revenue FROM order_items GROUP BY product_id) SELECT *,DENSE_RANK() OVER(ORDER BY revenue DESC) revenue_rank FROM x;


-- Query 062 | Advanced | Top three products per category
-- Explanation: Solves top-N per group.
WITH x AS(SELECT p.category_id,p.product_id,p.product_name,SUM(oi.quantity) units FROM products p JOIN order_items oi USING(product_id) GROUP BY p.category_id,p.product_id,p.product_name),r AS(SELECT *,ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY units DESC) rn FROM x) SELECT * FROM r WHERE rn<=3;


-- Query 063 | Advanced | Running monthly revenue
-- Explanation: Calculates a running total.
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month) SELECT month,revenue,SUM(revenue) OVER(ORDER BY month) running_revenue FROM m;


-- Query 064 | Advanced | Three-month moving average
-- Explanation: Smooths time-series revenue.
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month) SELECT month,revenue,ROUND(AVG(revenue) OVER(ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) moving_avg_3m FROM m;


-- Query 065 | Advanced | Month-over-month growth
-- Explanation: Uses LAG for growth.
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month),x AS(SELECT *,LAG(revenue) OVER(ORDER BY month) previous_revenue FROM m) SELECT *,ROUND(100*(revenue-previous_revenue)/previous_revenue,2) growth_pct FROM x;


-- Query 066 | Advanced | Customer spend percentile
-- Explanation: Segments customers into quartiles.
WITH x AS(SELECT customer_id,SUM(total_amount) spend FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,NTILE(4) OVER(ORDER BY spend DESC) value_quartile FROM x;


-- Query 067 | Advanced | RFM segmentation
-- Explanation: Combines recency, frequency, and monetary value.
WITH x AS(SELECT customer_id,DATEDIFF(CURDATE(),MAX(order_date)) recency,COUNT(*) frequency,SUM(total_amount) monetary FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,CASE WHEN recency<=90 AND frequency>=5 AND monetary>=30000 THEN 'Champion' WHEN recency>365 THEN 'At Risk' ELSE 'Regular' END segment FROM x;


-- Query 068 | Advanced | Customer lifetime value
-- Explanation: Uses the CLV view.
SELECT * FROM vw_customer_lifetime_value ORDER BY net_clv DESC LIMIT 100;


-- Query 069 | Advanced | Churn risk
-- Explanation: Creates explainable churn rules.
WITH x AS(SELECT customer_id,MAX(order_date) last_order,COUNT(*) orders FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,DATEDIFF(CURDATE(),last_order) inactive_days,CASE WHEN DATEDIFF(CURDATE(),last_order)>365 THEN 'High' WHEN DATEDIFF(CURDATE(),last_order)>180 THEN 'Medium' ELSE 'Low' END churn_risk FROM x;


-- Query 070 | Advanced | Frequently bought together
-- Explanation: Creates recommendation candidates.
SELECT a.product_id product_a,b.product_id product_b,COUNT(*) pair_orders FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id GROUP BY a.product_id,b.product_id HAVING COUNT(*)>=3 ORDER BY pair_orders DESC LIMIT 25;


-- Query 071 | Advanced | Recommend unpurchased popular products
-- Explanation: Recommends popular products not yet purchased.
WITH popular AS(SELECT product_id,SUM(quantity) units FROM order_items GROUP BY product_id) SELECT p.product_id,p.units FROM popular p WHERE NOT EXISTS(SELECT 1 FROM order_items oi JOIN orders o USING(order_id) WHERE o.customer_id=100 AND oi.product_id=p.product_id) ORDER BY p.units DESC LIMIT 10;


-- Query 072 | Advanced | On-time delivery percentage
-- Explanation: Calculates courier SLA performance.
SELECT courier_name,ROUND(100*SUM(delivered_at IS NOT NULL AND DATE(delivered_at)<=expected_delivery_date)/NULLIF(SUM(delivered_at IS NOT NULL),0),2) on_time_pct FROM shipments GROUP BY courier_name;


-- Query 073 | Advanced | Delivery delay effect on rating
-- Explanation: Links operations to customer satisfaction.
SELECT CASE WHEN DATE(s.delivered_at)>s.expected_delivery_date THEN 'Late' ELSE 'On Time' END delivery_group,ROUND(AVG(r.rating),2) avg_rating FROM shipments s JOIN product_reviews r USING(order_id) WHERE s.delivered_at IS NOT NULL GROUP BY delivery_group;


-- Query 074 | Advanced | Inventory turnover proxy
-- Explanation: Estimates inventory movement.
SELECT p.product_id,p.product_name,SUM(oi.quantity) units_sold,SUM(wi.quantity_available) current_stock,ROUND(SUM(oi.quantity)/NULLIF(AVG(wi.quantity_available),0),2) turnover_proxy FROM products p JOIN order_items oi USING(product_id) JOIN warehouse_inventory wi USING(product_id) GROUP BY p.product_id,p.product_name;


-- Query 075 | Advanced | Reorder recommendation
-- Explanation: Suggests simple reorder quantities.
SELECT warehouse_name,product_name,quantity_available,reorder_level,GREATEST(reorder_level*4-quantity_available,0) reorder_qty FROM vw_inventory_status WHERE stock_status='Reorder';


-- Query 076 | Advanced | Warehouse transfer candidates
-- Explanation: Matches low-stock and overstock warehouses.
SELECT low.product_id,low.warehouse_id destination,high.warehouse_id source,low.quantity_available low_stock,high.quantity_available high_stock FROM warehouse_inventory low JOIN products p USING(product_id) JOIN warehouse_inventory high ON high.product_id=low.product_id AND high.quantity_available>p.reorder_level*8 WHERE low.quantity_available<=p.reorder_level;


-- Query 077 | Advanced | Gross profit by category
-- Explanation: Calculates category contribution.
SELECT c.category_name,ROUND(SUM((oi.unit_price-oi.unit_cost)*oi.quantity-oi.discount_amount),2) gross_profit FROM order_items oi JOIN products p USING(product_id) JOIN categories c USING(category_id) JOIN orders o USING(order_id) WHERE o.order_status<>'Cancelled' GROUP BY c.category_id,c.category_name ORDER BY gross_profit DESC;


-- Query 078 | Advanced | Discount impact
-- Explanation: Compares discounted and full-price orders.
SELECT CASE WHEN discount_amount>0 THEN 'Discounted' ELSE 'Full Price' END order_type,COUNT(*) orders,ROUND(AVG(total_amount),2) avg_value,ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY order_type;


-- Query 079 | Advanced | Customer cohort
-- Explanation: Builds a cohort activity table.
WITH first_order AS(SELECT customer_id,DATE_FORMAT(MIN(order_date),'%Y-%m') cohort FROM orders GROUP BY customer_id) SELECT f.cohort,DATE_FORMAT(o.order_date,'%Y-%m') activity_month,COUNT(DISTINCT o.customer_id) active_customers FROM first_order f JOIN orders o USING(customer_id) GROUP BY f.cohort,activity_month;


-- Query 080 | Advanced | New versus returning revenue
-- Explanation: Separates new and returning revenue.
WITH first_order AS(SELECT customer_id,MIN(order_date) first_date FROM orders GROUP BY customer_id) SELECT DATE_FORMAT(o.order_date,'%Y-%m') month,CASE WHEN DATE(o.order_date)=DATE(f.first_date) THEN 'New' ELSE 'Returning' END customer_type,SUM(o.total_amount) revenue FROM orders o JOIN first_order f USING(customer_id) WHERE o.order_status<>'Cancelled' GROUP BY month,customer_type;


-- Query 081 | Advanced | Fraud failed-payment bursts
-- Explanation: Flags repeated failures.
SELECT o.customer_id,DATE(p.payment_date) payment_day,COUNT(*) failed_attempts,SUM(p.amount) attempted_amount FROM payments p JOIN orders o USING(order_id) WHERE p.payment_status='Failed' GROUP BY o.customer_id,DATE(p.payment_date) HAVING COUNT(*)>=2;


-- Query 082 | Advanced | High-return customers
-- Explanation: Detects possible return abuse.
WITH x AS(SELECT o.customer_id,COUNT(DISTINCT o.order_id) orders,COUNT(DISTINCT r.return_id) returns_count FROM orders o LEFT JOIN returns r USING(order_id) GROUP BY o.customer_id) SELECT *,ROUND(100*returns_count/NULLIF(orders,0),2) return_rate FROM x WHERE returns_count>=2 ORDER BY return_rate DESC;


-- Query 083 | Advanced | First-order high-value fraud rule
-- Explanation: Flags unusually valuable first orders.
WITH x AS(SELECT o.*,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) rn FROM orders o) SELECT order_id,customer_id,total_amount FROM x WHERE rn=1 AND total_amount>20000;


-- Query 084 | Advanced | Pivot quarterly revenue
-- Explanation: Creates a pivot-style report.
SELECT YEAR(order_date) year,SUM(CASE WHEN QUARTER(order_date)=1 THEN total_amount ELSE 0 END) Q1,SUM(CASE WHEN QUARTER(order_date)=2 THEN total_amount ELSE 0 END) Q2,SUM(CASE WHEN QUARTER(order_date)=3 THEN total_amount ELSE 0 END) Q3,SUM(CASE WHEN QUARTER(order_date)=4 THEN total_amount ELSE 0 END) Q4 FROM orders WHERE order_status<>'Cancelled' GROUP BY YEAR(order_date);


-- Query 085 | Advanced | Recursive category tree
-- Explanation: Traverses the category hierarchy.
WITH RECURSIVE tree AS(SELECT category_id,parent_category_id,category_name,0 level FROM categories WHERE parent_category_id IS NULL UNION ALL SELECT c.category_id,c.parent_category_id,c.category_name,t.level+1 FROM categories c JOIN tree t ON c.parent_category_id=t.category_id) SELECT * FROM tree ORDER BY category_id;


-- Query 086 | Advanced | Session conversion ranking
-- Explanation: Ranks channel-device combinations.
SELECT traffic_source,device_type,COUNT(*) sessions,SUM(converted) conversions,DENSE_RANK() OVER(ORDER BY SUM(converted)/COUNT(*) DESC) conversion_rank FROM customer_sessions GROUP BY traffic_source,device_type;


-- Query 087 | Advanced | Product revenue share
-- Explanation: Calculates contribution to total revenue.
WITH x AS(SELECT product_id,SUM(line_total) revenue FROM order_items GROUP BY product_id) SELECT product_id,revenue,ROUND(100*revenue/SUM(revenue) OVER(),2) revenue_share_pct FROM x ORDER BY revenue DESC;


-- Query 088 | Advanced | Pareto customer analysis
-- Explanation: Identifies customers generating the first 80% of revenue.
WITH x AS(SELECT customer_id,SUM(total_amount) spend FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id),y AS(SELECT *,SUM(spend) OVER(ORDER BY spend DESC)/SUM(spend) OVER() cumulative_share FROM x) SELECT * FROM y WHERE cumulative_share<=0.80;


-- Query 089 | Advanced | Supplier best price rank
-- Explanation: Ranks suppliers within each product.
SELECT product_id,supplier_id,supplier_price,RANK() OVER(PARTITION BY product_id ORDER BY supplier_price) price_rank FROM supplier_products;


-- Query 090 | Advanced | Data quality exception report
-- Explanation: Combines data-quality checks.
SELECT 'Payment mismatch' issue,COUNT(*) affected_rows FROM(SELECT o.order_id FROM orders o JOIN payments p USING(order_id) WHERE p.payment_status='Successful' GROUP BY o.order_id,o.total_amount HAVING ABS(o.total_amount-SUM(p.amount))>0.01)x UNION ALL SELECT 'Missing shipment',COUNT(*) FROM orders o LEFT JOIN shipments s USING(order_id) WHERE o.order_status IN('Shipped','Delivered') AND s.shipment_id IS NULL;


-- Query 091 | Database Engineering | Use order-total function
-- Explanation: Calls a stored function.
SELECT order_id,fn_order_total(order_id) total FROM orders LIMIT 20;


-- Query 092 | Database Engineering | Use customer segment function
-- Explanation: Calls the segmentation function.
SELECT customer_id,full_name,fn_customer_segment(customer_id) segment FROM customers LIMIT 100;


-- Query 093 | Database Engineering | Call monthly report procedure
-- Explanation: Runs a stored procedure.
CALL sp_monthly_sales_report(2026,1);


-- Query 094 | Database Engineering | Call shipment procedure
-- Explanation: Updates status transactionally.
CALL sp_update_shipment_status(1,'In Transit','Hyderabad Hub');


-- Query 095 | Database Engineering | Call transfer procedure
-- Explanation: Transfers stock with row locking.
CALL sp_transfer_stock(1,1,2,5);


-- Query 096 | Database Engineering | Transaction rollback demo
-- Explanation: Shows atomic rollback.
START TRANSACTION; UPDATE customers SET loyalty_points=999999 WHERE customer_id=1; ROLLBACK;


-- Query 097 | Database Engineering | Savepoint demo
-- Explanation: Rolls back only part of a transaction.
START TRANSACTION; UPDATE customers SET loyalty_points=loyalty_points+10 WHERE customer_id=1; SAVEPOINT s1; UPDATE customers SET customer_status='Blocked' WHERE customer_id=1; ROLLBACK TO s1; COMMIT;


-- Query 098 | Database Engineering | Explain customer order query
-- Explanation: Inspects execution behavior.
EXPLAIN ANALYZE SELECT customer_id,order_date,total_amount FROM orders WHERE customer_id=125 AND order_status='Delivered' ORDER BY order_date DESC;


-- Query 099 | Database Engineering | Sargable year query
-- Explanation: Uses an index-friendly date range.
SELECT COUNT(*),SUM(total_amount) FROM orders WHERE order_date>='2026-01-01' AND order_date<'2027-01-01';


-- Query 100 | Database Engineering | Analyze core tables
-- Explanation: Refreshes optimizer statistics.
ANALYZE TABLE orders,order_items,payments,warehouse_inventory,shipments;
