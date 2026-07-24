# NEXUS Query Library - 100 Explained Queries

## Query 001 - List active customers
**Level:** Beginner

**Purpose:** Filters customers by status.

```sql
SELECT customer_id,full_name,email FROM customers WHERE customer_status='Active' LIMIT 50;
```

## Query 002 - List products by price
**Level:** Beginner

**Purpose:** Sorts products from highest to lowest price.

```sql
SELECT product_id,product_name,selling_price FROM products ORDER BY selling_price DESC LIMIT 20;
```

## Query 003 - Count customers
**Level:** Beginner

**Purpose:** Counts all customer records.

```sql
SELECT COUNT(*) AS total_customers FROM customers;
```

## Query 004 - Average product price
**Level:** Beginner

**Purpose:** Calculates the average selling price.

```sql
SELECT ROUND(AVG(selling_price),2) AS average_price FROM products;
```

## Query 005 - Products in one category
**Level:** Beginner

**Purpose:** Filters products belonging to a selected category.

```sql
SELECT product_name FROM products WHERE category_id=1;
```

## Query 006 - Orders in a date range
**Level:** Beginner

**Purpose:** Uses a sargable date range.

```sql
SELECT order_id,order_date,total_amount FROM orders WHERE order_date>='2026-01-01' AND order_date<'2026-02-01';
```

## Query 007 - Successful payments
**Level:** Beginner

**Purpose:** Returns completed payments.

```sql
SELECT payment_id,order_id,amount FROM payments WHERE payment_status='Successful';
```

## Query 008 - Low stock rows
**Level:** Beginner

**Purpose:** Finds inventory rows with low available stock.

```sql
SELECT * FROM warehouse_inventory WHERE quantity_available<25;
```

## Query 009 - Delivered orders count
**Level:** Beginner

**Purpose:** Counts delivered orders.

```sql
SELECT COUNT(*) delivered_orders FROM orders WHERE order_status='Delivered';
```

## Query 010 - Revenue total
**Level:** Beginner

**Purpose:** Adds non-cancelled order totals.

```sql
SELECT ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled';
```

## Query 011 - Distinct customer cities
**Level:** Beginner

**Purpose:** Returns unique customer cities.

```sql
SELECT DISTINCT city FROM customer_addresses ORDER BY city;
```

## Query 012 - Top rated products
**Level:** Beginner

**Purpose:** Aggregates product ratings.

```sql
SELECT product_id,ROUND(AVG(rating),2) avg_rating FROM product_reviews GROUP BY product_id ORDER BY avg_rating DESC LIMIT 10;
```

## Query 013 - Orders by status
**Level:** Beginner

**Purpose:** Groups orders by operational status.

```sql
SELECT order_status,COUNT(*) order_count FROM orders GROUP BY order_status;
```

## Query 014 - Products by brand
**Level:** Beginner

**Purpose:** Counts products per brand.

```sql
SELECT brand,COUNT(*) product_count FROM products GROUP BY brand ORDER BY product_count DESC;
```

## Query 015 - Customers registered monthly
**Level:** Beginner

**Purpose:** Builds a monthly registration trend.

```sql
SELECT DATE_FORMAT(registration_date,'%Y-%m') month,COUNT(*) registrations FROM customers GROUP BY month ORDER BY month;
```

## Query 016 - Return reasons
**Level:** Beginner

**Purpose:** Shows common return reasons.

```sql
SELECT reason,COUNT(*) return_count FROM returns GROUP BY reason ORDER BY return_count DESC;
```

## Query 017 - Payment methods
**Level:** Beginner

**Purpose:** Counts payment-method usage.

```sql
SELECT payment_method,COUNT(*) usage_count FROM payments GROUP BY payment_method;
```

## Query 018 - Warehouses by capacity
**Level:** Beginner

**Purpose:** Ranks warehouse capacity.

```sql
SELECT warehouse_name,capacity_units FROM warehouses ORDER BY capacity_units DESC;
```

## Query 019 - High value orders
**Level:** Beginner

**Purpose:** Filters high-value orders.

```sql
SELECT order_id,customer_id,total_amount FROM orders WHERE total_amount>10000 ORDER BY total_amount DESC;
```

## Query 020 - Failed payments with reason
**Level:** Beginner

**Purpose:** Displays failed-payment reasons.

```sql
SELECT order_id,amount,failure_reason FROM payments WHERE payment_status='Failed';
```

## Query 021 - Promotion list
**Level:** Beginner

**Purpose:** Returns active promotions.

```sql
SELECT promo_code,discount_type,discount_value FROM promotions WHERE active=TRUE;
```

## Query 022 - Reviews with poor rating
**Level:** Beginner

**Purpose:** Filters dissatisfied reviews.

```sql
SELECT product_id,rating,review_text FROM product_reviews WHERE rating<=2;
```

## Query 023 - Inventory total per product
**Level:** Beginner

**Purpose:** Sums stock across warehouses.

```sql
SELECT product_id,SUM(quantity_available) total_stock FROM warehouse_inventory GROUP BY product_id;
```

## Query 024 - Average order value
**Level:** Beginner

**Purpose:** Calculates average order value.

```sql
SELECT ROUND(AVG(total_amount),2) average_order_value FROM orders WHERE order_status<>'Cancelled';
```

## Query 025 - Orders from mobile app
**Level:** Beginner

**Purpose:** Counts orders from the app channel.

```sql
SELECT COUNT(*) mobile_orders FROM orders WHERE channel='Mobile App';
```

## Query 026 - Orders with customer names
**Level:** Intermediate

**Purpose:** Demonstrates an INNER JOIN.

```sql
SELECT o.order_id,c.full_name,o.order_date,o.total_amount FROM orders o JOIN customers c USING(customer_id) LIMIT 100;
```

## Query 027 - Products with categories
**Level:** Intermediate

**Purpose:** Combines product and category data.

```sql
SELECT p.product_name,c.category_name,p.selling_price FROM products p JOIN categories c USING(category_id);
```

## Query 028 - Customers without orders
**Level:** Intermediate

**Purpose:** Uses LEFT JOIN to find missing related rows.

```sql
SELECT c.customer_id,c.full_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;
```

## Query 029 - Products never returned
**Level:** Intermediate

**Purpose:** Uses NOT EXISTS.

```sql
SELECT p.product_id,p.product_name FROM products p WHERE NOT EXISTS(SELECT 1 FROM returns r WHERE r.product_id=p.product_id);
```

## Query 030 - Customers with failed payments
**Level:** Intermediate

**Purpose:** Joins three transactional tables.

```sql
SELECT DISTINCT c.customer_id,c.full_name FROM customers c JOIN orders o USING(customer_id) JOIN payments p USING(order_id) WHERE p.payment_status='Failed';
```

## Query 031 - Order detail report
**Level:** Intermediate

**Purpose:** Builds a detailed sales report.

```sql
SELECT o.order_id,c.full_name,p.product_name,oi.quantity,oi.line_total FROM orders o JOIN customers c USING(customer_id) JOIN order_items oi USING(order_id) JOIN products p USING(product_id);
```

## Query 032 - Category revenue
**Level:** Intermediate

**Purpose:** Measures revenue by product category.

```sql
SELECT c.category_name,ROUND(SUM(oi.line_total),2) revenue FROM categories c JOIN products p USING(category_id) JOIN order_items oi USING(product_id) JOIN orders o USING(order_id) WHERE o.order_status<>'Cancelled' GROUP BY c.category_id,c.category_name ORDER BY revenue DESC;
```

## Query 033 - Customer order frequency
**Level:** Intermediate

**Purpose:** Counts orders per customer.

```sql
SELECT c.customer_id,c.full_name,COUNT(o.order_id) orders FROM customers c LEFT JOIN orders o USING(customer_id) GROUP BY c.customer_id,c.full_name ORDER BY orders DESC;
```

## Query 034 - Products above category average price
**Level:** Intermediate

**Purpose:** Uses a correlated subquery.

```sql
SELECT p.product_id,p.product_name,p.selling_price FROM products p WHERE p.selling_price>(SELECT AVG(p2.selling_price) FROM products p2 WHERE p2.category_id=p.category_id);
```

## Query 035 - Preferred supplier report
**Level:** Intermediate

**Purpose:** Links products to preferred suppliers.

```sql
SELECT p.product_name,s.supplier_name,sp.supplier_price FROM supplier_products sp JOIN products p USING(product_id) JOIN suppliers s USING(supplier_id) WHERE sp.preferred_supplier=TRUE;
```

## Query 036 - Warehouse stock value
**Level:** Intermediate

**Purpose:** Values inventory at cost.

```sql
SELECT w.warehouse_name,ROUND(SUM(wi.quantity_available*p.unit_cost),2) stock_value FROM warehouse_inventory wi JOIN warehouses w USING(warehouse_id) JOIN products p USING(product_id) GROUP BY w.warehouse_id,w.warehouse_name;
```

## Query 037 - Late deliveries
**Level:** Intermediate

**Purpose:** Finds shipments delivered after promise date.

```sql
SELECT shipment_id,order_id,expected_delivery_date,DATE(delivered_at) delivered_date FROM shipments WHERE delivered_at IS NOT NULL AND DATE(delivered_at)>expected_delivery_date;
```

## Query 038 - Customer return rate
**Level:** Intermediate

**Purpose:** Calculates return rate per customer.

```sql
SELECT o.customer_id,COUNT(DISTINCT r.return_id) returns_count,COUNT(DISTINCT o.order_id) orders_count,ROUND(100*COUNT(DISTINCT r.return_id)/COUNT(DISTINCT o.order_id),2) return_rate FROM orders o LEFT JOIN returns r USING(order_id) GROUP BY o.customer_id HAVING returns_count>0;
```

## Query 039 - Monthly revenue
**Level:** Intermediate

**Purpose:** Creates a time-series revenue report.

```sql
SELECT DATE_FORMAT(order_date,'%Y-%m') month,ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month ORDER BY month;
```

## Query 040 - Monthly profit
**Level:** Intermediate

**Purpose:** Uses the profitability view.

```sql
SELECT * FROM vw_profitability ORDER BY profit_month;
```

## Query 041 - Promotion performance
**Level:** Intermediate

**Purpose:** Compares promotional usage and revenue.

```sql
SELECT pr.promo_code,COUNT(o.order_id) uses,ROUND(SUM(o.total_amount),2) revenue FROM promotions pr LEFT JOIN orders o USING(promotion_id) GROUP BY pr.promotion_id,pr.promo_code;
```

## Query 042 - Repeat customers
**Level:** Intermediate

**Purpose:** Finds customers with repeated purchases.

```sql
SELECT customer_id,COUNT(*) orders FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id HAVING COUNT(*)>=2;
```

## Query 043 - Conversion rate by source
**Level:** Intermediate

**Purpose:** Measures marketing conversion.

```sql
SELECT traffic_source,COUNT(*) sessions,SUM(converted) conversions,ROUND(100*SUM(converted)/COUNT(*),2) conversion_rate FROM customer_sessions GROUP BY traffic_source;
```

## Query 044 - Stock status using CASE
**Level:** Intermediate

**Purpose:** Demonstrates CASE classification.

```sql
SELECT warehouse_id,product_id,quantity_available,CASE WHEN quantity_available<25 THEN 'Low' WHEN quantity_available>300 THEN 'High' ELSE 'Normal' END stock_band FROM warehouse_inventory;
```

## Query 045 - Orders with promotion or none
**Level:** Intermediate

**Purpose:** Uses COALESCE for missing promotions.

```sql
SELECT o.order_id,COALESCE(p.promo_code,'No Promotion') promotion,o.total_amount FROM orders o LEFT JOIN promotions p USING(promotion_id);
```

## Query 046 - Supplier price comparison
**Level:** Intermediate

**Purpose:** Compares multiple suppliers.

```sql
SELECT product_id,MIN(supplier_price) lowest_price,MAX(supplier_price) highest_price FROM supplier_products GROUP BY product_id HAVING COUNT(*)>1;
```

## Query 047 - Average rating and sales
**Level:** Intermediate

**Purpose:** Combines feedback and sales.

```sql
SELECT p.product_name,ROUND(AVG(r.rating),2) avg_rating,SUM(oi.quantity) units FROM products p LEFT JOIN product_reviews r USING(product_id) LEFT JOIN order_items oi USING(product_id) GROUP BY p.product_id,p.product_name;
```

## Query 048 - Delivered orders without reviews
**Level:** Intermediate

**Purpose:** Finds opportunities to request reviews.

```sql
SELECT DISTINCT o.order_id FROM orders o JOIN order_items oi USING(order_id) WHERE o.order_status='Delivered' AND NOT EXISTS(SELECT 1 FROM product_reviews r WHERE r.order_id=oi.order_id AND r.product_id=oi.product_id);
```

## Query 049 - Customers using both channels
**Level:** Intermediate

**Purpose:** Uses HAVING with distinct counts.

```sql
SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(DISTINCT channel)=2;
```

## Query 050 - Cities with high revenue
**Level:** Intermediate

**Purpose:** Aggregates revenue geographically.

```sql
SELECT a.city,ROUND(SUM(o.total_amount),2) revenue FROM orders o JOIN customer_addresses a ON a.address_id=o.shipping_address_id WHERE o.order_status<>'Cancelled' GROUP BY a.city HAVING revenue>100000 ORDER BY revenue DESC;
```

## Query 051 - Return refund total
**Level:** Intermediate

**Purpose:** Tracks refund costs over time.

```sql
SELECT DATE_FORMAT(return_date,'%Y-%m') month,ROUND(SUM(refund_amount),2) refunds FROM returns GROUP BY month;
```

## Query 052 - First order date
**Level:** Intermediate

**Purpose:** Finds first purchase dates.

```sql
SELECT customer_id,MIN(order_date) first_order_date FROM orders GROUP BY customer_id;
```

## Query 053 - Latest order per customer using correlated query
**Level:** Intermediate

**Purpose:** Returns each customer latest order.

```sql
SELECT o.* FROM orders o WHERE order_date=(SELECT MAX(o2.order_date) FROM orders o2 WHERE o2.customer_id=o.customer_id);
```

## Query 054 - Product margin percentage
**Level:** Intermediate

**Purpose:** Calculates gross product margin.

```sql
SELECT product_name,ROUND(100*(selling_price-unit_cost)/selling_price,2) margin_pct FROM products ORDER BY margin_pct DESC;
```

## Query 055 - Order payment mismatch
**Level:** Intermediate

**Purpose:** Checks financial data quality.

```sql
SELECT o.order_id,o.total_amount,SUM(p.amount) paid FROM orders o JOIN payments p USING(order_id) WHERE p.payment_status='Successful' GROUP BY o.order_id,o.total_amount HAVING ABS(o.total_amount-paid)>0.01;
```

## Query 056 - Duplicate-address signal
**Level:** Intermediate

**Purpose:** Creates a simple fraud signal.

```sql
SELECT address_line1,postal_code,COUNT(DISTINCT customer_id) customers FROM customer_addresses GROUP BY address_line1,postal_code HAVING customers>1;
```

## Query 057 - Products with JSON color
**Level:** Intermediate

**Purpose:** Queries a JSON attribute.

```sql
SELECT product_id,product_name,JSON_UNQUOTE(JSON_EXTRACT(attributes,'$.color')) color FROM products WHERE JSON_EXTRACT(attributes,'$.color')='"Black"';
```

## Query 058 - Customer preference language
**Level:** Intermediate

**Purpose:** Aggregates a JSON field.

```sql
SELECT JSON_UNQUOTE(JSON_EXTRACT(preferences,'$.language')) language,COUNT(*) customers FROM customers GROUP BY language;
```

## Query 059 - Temporary top products table
**Level:** Intermediate

**Purpose:** Demonstrates a temporary table.

```sql
CREATE TEMPORARY TABLE temp_top_products AS SELECT product_id,SUM(quantity) units FROM order_items GROUP BY product_id ORDER BY units DESC LIMIT 50; SELECT * FROM temp_top_products;
```

## Query 060 - Self join category hierarchy
**Level:** Intermediate

**Purpose:** Uses a self join for hierarchy.

```sql
SELECT child.category_name child_category,parent.category_name parent_category FROM categories child LEFT JOIN categories parent ON child.parent_category_id=parent.category_id;
```

## Query 061 - Rank products by revenue
**Level:** Advanced

**Purpose:** Uses DENSE_RANK.

```sql
WITH x AS(SELECT product_id,SUM(line_total) revenue FROM order_items GROUP BY product_id) SELECT *,DENSE_RANK() OVER(ORDER BY revenue DESC) revenue_rank FROM x;
```

## Query 062 - Top three products per category
**Level:** Advanced

**Purpose:** Solves top-N per group.

```sql
WITH x AS(SELECT p.category_id,p.product_id,p.product_name,SUM(oi.quantity) units FROM products p JOIN order_items oi USING(product_id) GROUP BY p.category_id,p.product_id,p.product_name),r AS(SELECT *,ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY units DESC) rn FROM x) SELECT * FROM r WHERE rn<=3;
```

## Query 063 - Running monthly revenue
**Level:** Advanced

**Purpose:** Calculates a running total.

```sql
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month) SELECT month,revenue,SUM(revenue) OVER(ORDER BY month) running_revenue FROM m;
```

## Query 064 - Three-month moving average
**Level:** Advanced

**Purpose:** Smooths time-series revenue.

```sql
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month) SELECT month,revenue,ROUND(AVG(revenue) OVER(ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) moving_avg_3m FROM m;
```

## Query 065 - Month-over-month growth
**Level:** Advanced

**Purpose:** Uses LAG for growth.

```sql
WITH m AS(SELECT DATE_FORMAT(order_date,'%Y-%m') month,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY month),x AS(SELECT *,LAG(revenue) OVER(ORDER BY month) previous_revenue FROM m) SELECT *,ROUND(100*(revenue-previous_revenue)/previous_revenue,2) growth_pct FROM x;
```

## Query 066 - Customer spend percentile
**Level:** Advanced

**Purpose:** Segments customers into quartiles.

```sql
WITH x AS(SELECT customer_id,SUM(total_amount) spend FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,NTILE(4) OVER(ORDER BY spend DESC) value_quartile FROM x;
```

## Query 067 - RFM segmentation
**Level:** Advanced

**Purpose:** Combines recency, frequency, and monetary value.

```sql
WITH x AS(SELECT customer_id,DATEDIFF(CURDATE(),MAX(order_date)) recency,COUNT(*) frequency,SUM(total_amount) monetary FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,CASE WHEN recency<=90 AND frequency>=5 AND monetary>=30000 THEN 'Champion' WHEN recency>365 THEN 'At Risk' ELSE 'Regular' END segment FROM x;
```

## Query 068 - Customer lifetime value
**Level:** Advanced

**Purpose:** Uses the CLV view.

```sql
SELECT * FROM vw_customer_lifetime_value ORDER BY net_clv DESC LIMIT 100;
```

## Query 069 - Churn risk
**Level:** Advanced

**Purpose:** Creates explainable churn rules.

```sql
WITH x AS(SELECT customer_id,MAX(order_date) last_order,COUNT(*) orders FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id) SELECT *,DATEDIFF(CURDATE(),last_order) inactive_days,CASE WHEN DATEDIFF(CURDATE(),last_order)>365 THEN 'High' WHEN DATEDIFF(CURDATE(),last_order)>180 THEN 'Medium' ELSE 'Low' END churn_risk FROM x;
```

## Query 070 - Frequently bought together
**Level:** Advanced

**Purpose:** Creates recommendation candidates.

```sql
SELECT a.product_id product_a,b.product_id product_b,COUNT(*) pair_orders FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id GROUP BY a.product_id,b.product_id HAVING COUNT(*)>=3 ORDER BY pair_orders DESC LIMIT 25;
```

## Query 071 - Recommend unpurchased popular products
**Level:** Advanced

**Purpose:** Recommends popular products not yet purchased.

```sql
WITH popular AS(SELECT product_id,SUM(quantity) units FROM order_items GROUP BY product_id) SELECT p.product_id,p.units FROM popular p WHERE NOT EXISTS(SELECT 1 FROM order_items oi JOIN orders o USING(order_id) WHERE o.customer_id=100 AND oi.product_id=p.product_id) ORDER BY p.units DESC LIMIT 10;
```

## Query 072 - On-time delivery percentage
**Level:** Advanced

**Purpose:** Calculates courier SLA performance.

```sql
SELECT courier_name,ROUND(100*SUM(delivered_at IS NOT NULL AND DATE(delivered_at)<=expected_delivery_date)/NULLIF(SUM(delivered_at IS NOT NULL),0),2) on_time_pct FROM shipments GROUP BY courier_name;
```

## Query 073 - Delivery delay effect on rating
**Level:** Advanced

**Purpose:** Links operations to customer satisfaction.

```sql
SELECT CASE WHEN DATE(s.delivered_at)>s.expected_delivery_date THEN 'Late' ELSE 'On Time' END delivery_group,ROUND(AVG(r.rating),2) avg_rating FROM shipments s JOIN product_reviews r USING(order_id) WHERE s.delivered_at IS NOT NULL GROUP BY delivery_group;
```

## Query 074 - Inventory turnover proxy
**Level:** Advanced

**Purpose:** Estimates inventory movement.

```sql
SELECT p.product_id,p.product_name,SUM(oi.quantity) units_sold,SUM(wi.quantity_available) current_stock,ROUND(SUM(oi.quantity)/NULLIF(AVG(wi.quantity_available),0),2) turnover_proxy FROM products p JOIN order_items oi USING(product_id) JOIN warehouse_inventory wi USING(product_id) GROUP BY p.product_id,p.product_name;
```

## Query 075 - Reorder recommendation
**Level:** Advanced

**Purpose:** Suggests simple reorder quantities.

```sql
SELECT warehouse_name,product_name,quantity_available,reorder_level,GREATEST(reorder_level*4-quantity_available,0) reorder_qty FROM vw_inventory_status WHERE stock_status='Reorder';
```

## Query 076 - Warehouse transfer candidates
**Level:** Advanced

**Purpose:** Matches low-stock and overstock warehouses.

```sql
SELECT low.product_id,low.warehouse_id destination,high.warehouse_id source,low.quantity_available low_stock,high.quantity_available high_stock FROM warehouse_inventory low JOIN products p USING(product_id) JOIN warehouse_inventory high ON high.product_id=low.product_id AND high.quantity_available>p.reorder_level*8 WHERE low.quantity_available<=p.reorder_level;
```

## Query 077 - Gross profit by category
**Level:** Advanced

**Purpose:** Calculates category contribution.

```sql
SELECT c.category_name,ROUND(SUM((oi.unit_price-oi.unit_cost)*oi.quantity-oi.discount_amount),2) gross_profit FROM order_items oi JOIN products p USING(product_id) JOIN categories c USING(category_id) JOIN orders o USING(order_id) WHERE o.order_status<>'Cancelled' GROUP BY c.category_id,c.category_name ORDER BY gross_profit DESC;
```

## Query 078 - Discount impact
**Level:** Advanced

**Purpose:** Compares discounted and full-price orders.

```sql
SELECT CASE WHEN discount_amount>0 THEN 'Discounted' ELSE 'Full Price' END order_type,COUNT(*) orders,ROUND(AVG(total_amount),2) avg_value,ROUND(SUM(total_amount),2) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY order_type;
```

## Query 079 - Customer cohort
**Level:** Advanced

**Purpose:** Builds a cohort activity table.

```sql
WITH first_order AS(SELECT customer_id,DATE_FORMAT(MIN(order_date),'%Y-%m') cohort FROM orders GROUP BY customer_id) SELECT f.cohort,DATE_FORMAT(o.order_date,'%Y-%m') activity_month,COUNT(DISTINCT o.customer_id) active_customers FROM first_order f JOIN orders o USING(customer_id) GROUP BY f.cohort,activity_month;
```

## Query 080 - New versus returning revenue
**Level:** Advanced

**Purpose:** Separates new and returning revenue.

```sql
WITH first_order AS(SELECT customer_id,MIN(order_date) first_date FROM orders GROUP BY customer_id) SELECT DATE_FORMAT(o.order_date,'%Y-%m') month,CASE WHEN DATE(o.order_date)=DATE(f.first_date) THEN 'New' ELSE 'Returning' END customer_type,SUM(o.total_amount) revenue FROM orders o JOIN first_order f USING(customer_id) WHERE o.order_status<>'Cancelled' GROUP BY month,customer_type;
```

## Query 081 - Fraud failed-payment bursts
**Level:** Advanced

**Purpose:** Flags repeated failures.

```sql
SELECT o.customer_id,DATE(p.payment_date) payment_day,COUNT(*) failed_attempts,SUM(p.amount) attempted_amount FROM payments p JOIN orders o USING(order_id) WHERE p.payment_status='Failed' GROUP BY o.customer_id,DATE(p.payment_date) HAVING COUNT(*)>=2;
```

## Query 082 - High-return customers
**Level:** Advanced

**Purpose:** Detects possible return abuse.

```sql
WITH x AS(SELECT o.customer_id,COUNT(DISTINCT o.order_id) orders,COUNT(DISTINCT r.return_id) returns_count FROM orders o LEFT JOIN returns r USING(order_id) GROUP BY o.customer_id) SELECT *,ROUND(100*returns_count/NULLIF(orders,0),2) return_rate FROM x WHERE returns_count>=2 ORDER BY return_rate DESC;
```

## Query 083 - First-order high-value fraud rule
**Level:** Advanced

**Purpose:** Flags unusually valuable first orders.

```sql
WITH x AS(SELECT o.*,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) rn FROM orders o) SELECT order_id,customer_id,total_amount FROM x WHERE rn=1 AND total_amount>20000;
```

## Query 084 - Pivot quarterly revenue
**Level:** Advanced

**Purpose:** Creates a pivot-style report.

```sql
SELECT YEAR(order_date) year,SUM(CASE WHEN QUARTER(order_date)=1 THEN total_amount ELSE 0 END) Q1,SUM(CASE WHEN QUARTER(order_date)=2 THEN total_amount ELSE 0 END) Q2,SUM(CASE WHEN QUARTER(order_date)=3 THEN total_amount ELSE 0 END) Q3,SUM(CASE WHEN QUARTER(order_date)=4 THEN total_amount ELSE 0 END) Q4 FROM orders WHERE order_status<>'Cancelled' GROUP BY YEAR(order_date);
```

## Query 085 - Recursive category tree
**Level:** Advanced

**Purpose:** Traverses the category hierarchy.

```sql
WITH RECURSIVE tree AS(SELECT category_id,parent_category_id,category_name,0 level FROM categories WHERE parent_category_id IS NULL UNION ALL SELECT c.category_id,c.parent_category_id,c.category_name,t.level+1 FROM categories c JOIN tree t ON c.parent_category_id=t.category_id) SELECT * FROM tree ORDER BY category_id;
```

## Query 086 - Session conversion ranking
**Level:** Advanced

**Purpose:** Ranks channel-device combinations.

```sql
SELECT traffic_source,device_type,COUNT(*) sessions,SUM(converted) conversions,DENSE_RANK() OVER(ORDER BY SUM(converted)/COUNT(*) DESC) conversion_rank FROM customer_sessions GROUP BY traffic_source,device_type;
```

## Query 087 - Product revenue share
**Level:** Advanced

**Purpose:** Calculates contribution to total revenue.

```sql
WITH x AS(SELECT product_id,SUM(line_total) revenue FROM order_items GROUP BY product_id) SELECT product_id,revenue,ROUND(100*revenue/SUM(revenue) OVER(),2) revenue_share_pct FROM x ORDER BY revenue DESC;
```

## Query 088 - Pareto customer analysis
**Level:** Advanced

**Purpose:** Identifies customers generating the first 80% of revenue.

```sql
WITH x AS(SELECT customer_id,SUM(total_amount) spend FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id),y AS(SELECT *,SUM(spend) OVER(ORDER BY spend DESC)/SUM(spend) OVER() cumulative_share FROM x) SELECT * FROM y WHERE cumulative_share<=0.80;
```

## Query 089 - Supplier best price rank
**Level:** Advanced

**Purpose:** Ranks suppliers within each product.

```sql
SELECT product_id,supplier_id,supplier_price,RANK() OVER(PARTITION BY product_id ORDER BY supplier_price) price_rank FROM supplier_products;
```

## Query 090 - Data quality exception report
**Level:** Advanced

**Purpose:** Combines data-quality checks.

```sql
SELECT 'Payment mismatch' issue,COUNT(*) affected_rows FROM(SELECT o.order_id FROM orders o JOIN payments p USING(order_id) WHERE p.payment_status='Successful' GROUP BY o.order_id,o.total_amount HAVING ABS(o.total_amount-SUM(p.amount))>0.01)x UNION ALL SELECT 'Missing shipment',COUNT(*) FROM orders o LEFT JOIN shipments s USING(order_id) WHERE o.order_status IN('Shipped','Delivered') AND s.shipment_id IS NULL;
```

## Query 091 - Use order-total function
**Level:** Database Engineering

**Purpose:** Calls a stored function.

```sql
SELECT order_id,fn_order_total(order_id) total FROM orders LIMIT 20;
```

## Query 092 - Use customer segment function
**Level:** Database Engineering

**Purpose:** Calls the segmentation function.

```sql
SELECT customer_id,full_name,fn_customer_segment(customer_id) segment FROM customers LIMIT 100;
```

## Query 093 - Call monthly report procedure
**Level:** Database Engineering

**Purpose:** Runs a stored procedure.

```sql
CALL sp_monthly_sales_report(2026,1);
```

## Query 094 - Call shipment procedure
**Level:** Database Engineering

**Purpose:** Updates status transactionally.

```sql
CALL sp_update_shipment_status(1,'In Transit','Hyderabad Hub');
```

## Query 095 - Call transfer procedure
**Level:** Database Engineering

**Purpose:** Transfers stock with row locking.

```sql
CALL sp_transfer_stock(1,1,2,5);
```

## Query 096 - Transaction rollback demo
**Level:** Database Engineering

**Purpose:** Shows atomic rollback.

```sql
START TRANSACTION; UPDATE customers SET loyalty_points=999999 WHERE customer_id=1; ROLLBACK;
```

## Query 097 - Savepoint demo
**Level:** Database Engineering

**Purpose:** Rolls back only part of a transaction.

```sql
START TRANSACTION; UPDATE customers SET loyalty_points=loyalty_points+10 WHERE customer_id=1; SAVEPOINT s1; UPDATE customers SET customer_status='Blocked' WHERE customer_id=1; ROLLBACK TO s1; COMMIT;
```

## Query 098 - Explain customer order query
**Level:** Database Engineering

**Purpose:** Inspects execution behavior.

```sql
EXPLAIN ANALYZE SELECT customer_id,order_date,total_amount FROM orders WHERE customer_id=125 AND order_status='Delivered' ORDER BY order_date DESC;
```

## Query 099 - Sargable year query
**Level:** Database Engineering

**Purpose:** Uses an index-friendly date range.

```sql
SELECT COUNT(*),SUM(total_amount) FROM orders WHERE order_date>='2026-01-01' AND order_date<'2027-01-01';
```

## Query 100 - Analyze core tables
**Level:** Database Engineering

**Purpose:** Refreshes optimizer statistics.

```sql
ANALYZE TABLE orders,order_items,payments,warehouse_inventory,shipments;
```
