USE nexus_intermediate;
-- Foreign-key and filter indexes
CREATE INDEX idx_addresses_customer_default ON customer_addresses(customer_id, is_default);
CREATE INDEX idx_sessions_customer_date ON customer_sessions(customer_id, session_start);
CREATE INDEX idx_sessions_source_conversion ON customer_sessions(traffic_source, converted);
CREATE INDEX idx_products_category_status ON products(category_id, product_status);
CREATE INDEX idx_products_brand_price ON products(brand, selling_price);
CREATE INDEX idx_supplier_products_product_preferred ON supplier_products(product_id, preferred_supplier);
CREATE INDEX idx_inventory_product_quantity ON warehouse_inventory(product_id, quantity_available);
CREATE INDEX idx_movements_product_time ON inventory_movements(product_id, movement_time);
CREATE INDEX idx_movements_warehouse_type_time ON inventory_movements(warehouse_id, movement_type, movement_time);
CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX idx_orders_status_date ON orders(order_status, order_date);
CREATE INDEX idx_orders_date_total ON orders(order_date, total_amount);
CREATE INDEX idx_order_items_product_order ON order_items(product_id, order_id);
CREATE INDEX idx_payments_order_status ON payments(order_id, payment_status);
CREATE INDEX idx_payments_status_date_amount ON payments(payment_status, payment_date, amount);
CREATE INDEX idx_shipments_status_expected ON shipments(current_status, expected_delivery_date);
CREATE INDEX idx_tracking_shipment_time ON shipment_tracking(shipment_id, event_time);
CREATE INDEX idx_returns_status_date ON returns(return_status, return_date);
CREATE INDEX idx_returns_product_reason ON returns(product_id, reason);
CREATE INDEX idx_reviews_product_rating ON product_reviews(product_id, rating);

-- Covering indexes for common reports
CREATE INDEX idx_orders_cover_customer_report
  ON orders(customer_id, order_status, order_date, total_amount);
CREATE INDEX idx_inventory_cover_reorder
  ON warehouse_inventory(product_id, warehouse_id, quantity_available, quantity_reserved);
