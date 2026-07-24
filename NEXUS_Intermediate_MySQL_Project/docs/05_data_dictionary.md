# Data Dictionary Summary
| Table | Purpose | Main Key |
|---|---|---|
| customers | Customer identity and preferences | customer_id |
| customer_addresses | Shipping addresses | address_id |
| customer_sessions | Digital engagement | session_id |
| categories | Product hierarchy | category_id |
| products | Product catalogue and prices | product_id |
| suppliers | Supplier master | supplier_id |
| supplier_products | Product-supplier relationship | supplier_id + product_id |
| warehouses | Fulfilment locations | warehouse_id |
| warehouse_inventory | Stock by product and warehouse | warehouse_id + product_id |
| inventory_movements | Stock audit trail | movement_id |
| promotions | Discount definitions | promotion_id |
| orders | Order header | order_id |
| order_items | Purchased products | order_id + product_id |
| payments | Payment records and risk JSON | payment_id |
| shipments | Order shipment | shipment_id |
| shipment_tracking | Shipment timeline | tracking_event_id |
| returns | Returned order items | return_id |
| product_reviews | Verified product feedback | review_id |
