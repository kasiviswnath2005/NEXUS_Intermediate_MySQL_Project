USE nexus_intermediate;

-- Helper table used only for fast, SQL-only, set-based data generation.
DROP TABLE IF EXISTS helper_numbers;
CREATE TABLE helper_numbers (n INT PRIMARY KEY);
INSERT INTO helper_numbers(n)
SELECT ones.n + tens.n*10 + hundreds.n*100 + thousands.n*1000 + ten_thousands.n*10000
FROM
 (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
  UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) ones
CROSS JOIN
 (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
  UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) tens
CROSS JOIN
 (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
  UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) hundreds
CROSS JOIN
 (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
  UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) thousands
CROSS JOIN
 (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
  UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) ten_thousands;

INSERT INTO categories(parent_category_id, category_name, description) VALUES
(NULL,'Electronics','Consumer electronic products'),
(NULL,'Fashion','Clothing and accessories'),
(NULL,'Home & Kitchen','Home and kitchen products'),
(NULL,'Beauty','Beauty and personal care'),
(NULL,'Sports','Sports and fitness products'),
(1,'Mobiles','Smartphones and mobile accessories'),
(1,'Computers','Computers and accessories'),
(2,'Men Fashion','Men clothing and accessories'),
(2,'Women Fashion','Women clothing and accessories'),
(3,'Kitchen Appliances','Kitchen appliances'),
(3,'Furniture','Furniture and decor'),
(4,'Skin Care','Skin care products'),
(5,'Fitness Equipment','Fitness products'),
(5,'Outdoor','Outdoor equipment'),
(1,'Audio','Headphones and speakers'),
(3,'Home Improvement','Tools and home improvement'),
(2,'Footwear','Shoes and footwear'),
(4,'Hair Care','Hair care products'),
(5,'Team Sports','Cricket and football products'),
(3,'Bedding','Bedding products');

INSERT INTO suppliers(supplier_name, contact_email, city, rating, active)
SELECT CONCAT('Supplier ', LPAD(n+1,3,'0')),
       CONCAT('supplier', n+1, '@nexusdemo.com'),
       ELT(MOD(n,8)+1,'Hyderabad','Bengaluru','Mumbai','Chennai','Delhi','Pune','Kolkata','Ahmedabad'),
       ROUND(3.00 + MOD(n,20)/10, 2), TRUE
FROM helper_numbers WHERE n < 50;

INSERT INTO warehouses(warehouse_name, city, state_name, capacity_units, active) VALUES
('North Hub Delhi','Delhi','Delhi',200000,TRUE),
('West Hub Mumbai','Mumbai','Maharashtra',180000,TRUE),
('South Hub Bengaluru','Bengaluru','Karnataka',180000,TRUE),
('South Central Hub Hyderabad','Hyderabad','Telangana',160000,TRUE),
('East Hub Kolkata','Kolkata','West Bengal',140000,TRUE),
('Central Hub Nagpur','Nagpur','Maharashtra',120000,TRUE),
('Tamil Nadu Hub Chennai','Chennai','Tamil Nadu',150000,TRUE),
('Gujarat Hub Ahmedabad','Ahmedabad','Gujarat',130000,TRUE);

INSERT INTO promotions(promo_code,promotion_name,discount_type,discount_value,minimum_order_value,start_date,end_date,usage_limit,active) VALUES
('WELCOME10','New Customer Discount','PERCENT',10,500,'2024-01-01','2027-12-31',NULL,TRUE),
('SAVE200','Flat Savings','FIXED',200,2000,'2024-01-01','2027-12-31',10000,TRUE),
('FESTIVE15','Festival Sale','PERCENT',15,1500,'2025-09-01','2027-11-30',20000,TRUE),
('APP5','Mobile App Offer','PERCENT',5,300,'2024-01-01','2027-12-31',NULL,TRUE),
('FREESHIP','Shipping Offer','FIXED',80,999,'2024-01-01','2027-12-31',NULL,TRUE);

INSERT INTO customers(full_name,email,phone,gender,date_of_birth,registration_date,customer_status,loyalty_points,preferences)
SELECT CONCAT('Customer ', LPAD(n+1,5,'0')),
       CONCAT('customer', n+1, '@example.com'),
       CONCAT('9', LPAD(MOD(700000000 + n*7919, 999999999),9,'0')),
       ELT(MOD(n,4)+1,'Male','Female','Other','Prefer not to say'),
       DATE_ADD('1970-01-01', INTERVAL MOD(n*37,12000) DAY),
       DATE_ADD('2023-01-01 08:00:00', INTERVAL MOD(n*97,1200) DAY),
       IF(MOD(n,25)=0,'Inactive','Active'), MOD(n*43,3000),
       JSON_OBJECT('preferred_channel',IF(MOD(n,2)=0,'Mobile App','Website'),'language',ELT(MOD(n,3)+1,'English','Hindi','Telugu'))
FROM helper_numbers WHERE n < 8000;

INSERT INTO customer_addresses(customer_id,address_type,address_line1,city,state_name,postal_code,country,is_default,created_at)
SELECT n+1,
       IF(MOD(n,4)=0,'Work','Home'),
       CONCAT((MOD(n*19,999)+1),' Sample Road'),
       ELT(MOD(n,10)+1,'Hyderabad','Bengaluru','Mumbai','Chennai','Delhi','Pune','Kolkata','Ahmedabad','Jaipur','Lucknow'),
       ELT(MOD(n,10)+1,'Telangana','Karnataka','Maharashtra','Tamil Nadu','Delhi','Maharashtra','West Bengal','Gujarat','Rajasthan','Uttar Pradesh'),
       LPAD(500000+MOD(n*53,499999),6,'0'),'India',TRUE,
       DATE_ADD('2023-01-01',INTERVAL MOD(n*17,1000) DAY)
FROM helper_numbers WHERE n < 8000;
INSERT INTO customer_addresses(customer_id,address_type,address_line1,city,state_name,postal_code,country,is_default,created_at)
SELECT n+1,'Other',CONCAT((MOD(n*23,999)+1),' Alternate Street'),
       ELT(MOD(n+3,10)+1,'Hyderabad','Bengaluru','Mumbai','Chennai','Delhi','Pune','Kolkata','Ahmedabad','Jaipur','Lucknow'),
       ELT(MOD(n+3,10)+1,'Telangana','Karnataka','Maharashtra','Tamil Nadu','Delhi','Maharashtra','West Bengal','Gujarat','Rajasthan','Uttar Pradesh'),
       LPAD(500000+MOD(n*71,499999),6,'0'),'India',FALSE,
       DATE_ADD('2023-06-01',INTERVAL MOD(n*13,900) DAY)
FROM helper_numbers WHERE n < 2000;

INSERT INTO products(sku,category_id,product_name,brand,unit_cost,selling_price,reorder_level,product_status,attributes,created_at)
SELECT CONCAT('NX-',LPAD(n+1,6,'0')),
       MOD(n,20)+1,
       CONCAT(ELT(MOD(n,10)+1,'Prime','Smart','Classic','Pro','Eco','Ultra','Daily','Active','Elite','Essential'),' Product ',n+1),
       CONCAT('Brand ',CHAR(65+MOD(n,20))),
       ROUND(100 + MOD(n*73,4900),2),
       ROUND((100 + MOD(n*73,4900)) * (1.18 + MOD(n,18)/100),2),
       10+MOD(n,40),
       IF(MOD(n,100)=0,'Inactive','Active'),
       JSON_OBJECT('color',ELT(MOD(n,5)+1,'Black','White','Blue','Red','Green'),'warranty_months',MOD(n,25)),
       DATE_ADD('2023-01-01',INTERVAL MOD(n*31,1000) DAY)
FROM helper_numbers WHERE n < 2000;

INSERT INTO supplier_products(supplier_id,product_id,supplier_price,lead_time_days,minimum_order_quantity,preferred_supplier)
SELECT MOD(n,50)+1, n+1, ROUND((100+MOD(n*73,4900))*0.96,2), 3+MOD(n,25), 10+MOD(n,40), TRUE
FROM helper_numbers WHERE n < 2000;
INSERT IGNORE INTO supplier_products(supplier_id,product_id,supplier_price,lead_time_days,minimum_order_quantity,preferred_supplier)
SELECT MOD(n+17,50)+1, n+1, ROUND((100+MOD(n*73,4900))*0.99,2), 5+MOD(n,30), 10+MOD(n,50), FALSE
FROM helper_numbers WHERE n < 2000;

INSERT INTO warehouse_inventory(warehouse_id,product_id,quantity_available,quantity_reserved,last_restocked_at)
SELECT w.warehouse_id,p.product_id,50+MOD(p.product_id*13+w.warehouse_id*29,450),MOD(p.product_id+w.warehouse_id,20),
       DATE_SUB('2026-07-01 10:00:00',INTERVAL MOD(p.product_id*w.warehouse_id,120) DAY)
FROM warehouses w CROSS JOIN products p;

INSERT INTO orders(customer_id,shipping_address_id,promotion_id,order_date,order_status,subtotal,discount_amount,shipping_fee,tax_amount,total_amount,channel)
SELECT MOD(n*37,8000)+1,
       MOD(n*37,8000)+1,
       IF(MOD(n,5)=0,MOD(n,5)+1,NULL),
       DATE_ADD('2024-01-01 08:00:00',INTERVAL MOD(n*83,900) DAY),
       ELT(MOD(n,20)+1,'Delivered','Delivered','Delivered','Delivered','Delivered','Delivered','Delivered','Delivered','Delivered','Delivered','Shipped','Packed','Confirmed','Cancelled','Returned','Delivered','Delivered','Delivered','Delivered','Delivered'),
       0,0,IF(MOD(n,4)=0,0,80),0,0,
       IF(MOD(n,3)=0,'Mobile App','Website')
FROM helper_numbers WHERE n < 20000;

INSERT INTO order_items(order_id,product_id,warehouse_id,quantity,unit_price,unit_cost,discount_amount,line_total)
SELECT n+1, MOD(n*17,2000)+1, MOD(n,8)+1, MOD(n,3)+1,
       p.selling_price,p.unit_cost,0,ROUND(p.selling_price*(MOD(n,3)+1),2)
FROM helper_numbers h JOIN products p ON p.product_id=MOD(h.n*17,2000)+1 WHERE n < 20000;
INSERT IGNORE INTO order_items(order_id,product_id,warehouse_id,quantity,unit_price,unit_cost,discount_amount,line_total)
SELECT MOD(n,20000)+1, MOD(n*29+7,2000)+1, MOD(n+3,8)+1, MOD(n,2)+1,
       p.selling_price,p.unit_cost,IF(MOD(n,6)=0,ROUND(p.selling_price*0.05,2),0),
       ROUND(p.selling_price*(MOD(n,2)+1)-IF(MOD(n,6)=0,p.selling_price*0.05,0),2)
FROM helper_numbers h JOIN products p ON p.product_id=MOD(h.n*29+7,2000)+1 WHERE n < 20000;
INSERT IGNORE INTO order_items(order_id,product_id,warehouse_id,quantity,unit_price,unit_cost,discount_amount,line_total)
SELECT MOD(n,15000)+1, MOD(n*43+11,2000)+1, MOD(n+5,8)+1, 1,
       p.selling_price,p.unit_cost,0,p.selling_price
FROM helper_numbers h JOIN products p ON p.product_id=MOD(h.n*43+11,2000)+1 WHERE n < 15000;

UPDATE orders o
JOIN (SELECT order_id,SUM(line_total) subtotal FROM order_items GROUP BY order_id) x USING(order_id)
SET o.subtotal=x.subtotal,
    o.discount_amount=IF(o.promotion_id IS NULL,0,LEAST(x.subtotal*0.10,500)),
    o.tax_amount=ROUND((x.subtotal-IF(o.promotion_id IS NULL,0,LEAST(x.subtotal*0.10,500)))*0.18,2),
    o.total_amount=ROUND(x.subtotal-IF(o.promotion_id IS NULL,0,LEAST(x.subtotal*0.10,500))+o.shipping_fee+
      (x.subtotal-IF(o.promotion_id IS NULL,0,LEAST(x.subtotal*0.10,500)))*0.18,2);

INSERT INTO payments(order_id,payment_date,payment_method,payment_status,amount,transaction_reference,failure_reason,risk_details)
SELECT order_id,DATE_ADD(order_date,INTERVAL 5 MINUTE),
       ELT(MOD(order_id,6)+1,'UPI','Credit Card','Debit Card','Net Banking','COD','Wallet'),
       IF(MOD(order_id,17)=0,'Failed','Successful'), total_amount,
       CONCAT('TXN-',LPAD(order_id,10,'0')),
       IF(MOD(order_id,17)=0,'Bank declined transaction',NULL),
       JSON_OBJECT('ip_risk',MOD(order_id,100),'first_order',order_id<=8000)
FROM orders;

INSERT INTO shipments(order_id,warehouse_id,courier_name,tracking_number,shipped_at,expected_delivery_date,delivered_at,current_status,shipping_cost)
SELECT o.order_id,MOD(o.order_id,8)+1,
       ELT(MOD(o.order_id,5)+1,'BlueDart','Delhivery','DTDC','Ekart','XpressBees'),
       CONCAT('TRK-',LPAD(o.order_id,10,'0')),
       DATE_ADD(o.order_date,INTERVAL 1 DAY),
       DATE(DATE_ADD(o.order_date,INTERVAL 5+MOD(o.order_id,4) DAY)),
       CASE WHEN o.order_status IN ('Delivered','Returned') THEN DATE_ADD(o.order_date,INTERVAL 3+MOD(o.order_id,8) DAY) ELSE NULL END,
       CASE WHEN o.order_status IN ('Delivered','Returned') THEN 'Delivered' WHEN o.order_status='Cancelled' THEN 'Failed' ELSE 'In Transit' END,
       50+MOD(o.order_id,100)
FROM orders o WHERE o.order_status <> 'Cancelled' AND o.order_id <= 18000;

INSERT INTO shipment_tracking(shipment_id,status,event_time,location,remarks)
SELECT shipment_id,'Created',shipped_at, 'Origin Warehouse','Shipment created' FROM shipments;
INSERT INTO shipment_tracking(shipment_id,status,event_time,location,remarks)
SELECT shipment_id,'In Transit',DATE_ADD(shipped_at,INTERVAL 1 DAY), 'Regional Hub','Shipment moving' FROM shipments;
INSERT INTO shipment_tracking(shipment_id,status,event_time,location,remarks)
SELECT shipment_id,'Delivered',delivered_at, 'Customer City','Delivered successfully' FROM shipments WHERE delivered_at IS NOT NULL;

INSERT INTO returns(order_id,product_id,quantity,return_date,reason,return_status,refund_amount)
SELECT oi.order_id,oi.product_id,1,DATE_ADD(o.order_date,INTERVAL 10+MOD(oi.order_id,20) DAY),
       ELT(MOD(oi.order_id,6)+1,'Damaged','Wrong Item','Size Issue','Quality Issue','Changed Mind','Other'),
       ELT(MOD(oi.order_id,4)+1,'Approved','Received','Refunded','Rejected'),
       IF(MOD(oi.order_id,4)=3,oi.unit_price,0)
FROM order_items oi JOIN orders o USING(order_id)
WHERE MOD(oi.order_id*31+oi.product_id,17)=0 LIMIT 3000;

INSERT INTO product_reviews(customer_id,product_id,order_id,rating,review_title,review_text,review_date,verified_purchase)
SELECT o.customer_id,oi.product_id,oi.order_id,1+MOD(oi.order_id+oi.product_id,5),
       ELT(MOD(oi.order_id,4)+1,'Good product','Value for money','Average experience','Recommended'),
       CONCAT('Review for product ',oi.product_id),DATE_ADD(o.order_date,INTERVAL 15 DAY),TRUE
FROM order_items oi JOIN orders o USING(order_id)
WHERE o.order_status IN ('Delivered','Returned') AND MOD(oi.order_id+oi.product_id,7)=0 LIMIT 7000;

INSERT INTO customer_sessions(customer_id,session_start,session_end,device_type,traffic_source,pages_viewed,converted)
SELECT MOD(n*37,8000)+1,
       DATE_ADD('2024-01-01 06:00:00',INTERVAL MOD(n*47,900) DAY),
       DATE_ADD(DATE_ADD('2024-01-01 06:00:00',INTERVAL MOD(n*47,900) DAY),INTERVAL 5+MOD(n,55) MINUTE),
       ELT(MOD(n,3)+1,'Mobile','Desktop','Tablet'),
       ELT(MOD(n,5)+1,'Direct','Search','Social','Email','Advertisement'),
       1+MOD(n,25), MOD(n,4)=0
FROM helper_numbers WHERE n < 20000;

INSERT INTO inventory_movements(warehouse_id,product_id,movement_type,quantity_change,reference_type,reference_id,movement_time,notes)
SELECT warehouse_id,product_id,'SALE',-quantity,'ORDER',order_id,
       DATE_ADD('2024-01-01',INTERVAL MOD(order_id*83,900) DAY),'Generated sale movement'
FROM order_items LIMIT 40000;

DROP TABLE helper_numbers;
