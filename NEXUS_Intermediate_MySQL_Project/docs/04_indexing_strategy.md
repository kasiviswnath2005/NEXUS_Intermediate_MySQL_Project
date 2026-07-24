# Indexing Strategy
- orders(customer_id, order_date): customer purchase history.
- orders(order_status, order_date): operational and time-based reports.
- order_items(product_id, order_id): product sales and recommendations.
- payments(payment_status, payment_date, amount): payment and fraud reports.
- warehouse_inventory(product_id, quantity_available): stock searches.
- shipments(current_status, expected_delivery_date): delayed-delivery monitoring.
- shipment_tracking(shipment_id, event_time): tracking timeline.
- Covering indexes include columns needed by frequent reports, reducing extra table reads.

Indexes are not added to every column because indexes consume storage and slow inserts and updates.
