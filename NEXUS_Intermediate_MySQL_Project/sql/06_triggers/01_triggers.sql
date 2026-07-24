USE nexus_intermediate;
DELIMITER $$
CREATE TRIGGER trg_inventory_nonnegative BEFORE UPDATE ON warehouse_inventory FOR EACH ROW
BEGIN
  IF NEW.quantity_available<0 OR NEW.quantity_reserved<0 OR NEW.quantity_reserved>NEW.quantity_available THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid inventory quantity';
  END IF;
END$$

CREATE TRIGGER trg_order_item_line_total BEFORE INSERT ON order_items FOR EACH ROW
BEGIN
  SET NEW.line_total=(NEW.unit_price*NEW.quantity)-NEW.discount_amount;
END$$

CREATE TRIGGER trg_tracking_updates_shipment AFTER INSERT ON shipment_tracking FOR EACH ROW
BEGIN
  UPDATE shipments SET current_status=NEW.status,
    delivered_at=CASE WHEN NEW.status='Delivered' THEN NEW.event_time ELSE delivered_at END
  WHERE shipment_id=NEW.shipment_id;
END$$

CREATE TRIGGER trg_review_only_delivered BEFORE INSERT ON product_reviews FOR EACH ROW
BEGIN
  IF NOT EXISTS(SELECT 1 FROM orders WHERE order_id=NEW.order_id AND order_status IN('Delivered','Returned')) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Only delivered orders can be reviewed';
  END IF;
END$$
DELIMITER ;
