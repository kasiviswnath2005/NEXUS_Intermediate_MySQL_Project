USE nexus_intermediate;
DELIMITER $$
CREATE PROCEDURE sp_update_shipment_status(IN p_shipment_id BIGINT UNSIGNED,IN p_status VARCHAR(30),IN p_location VARCHAR(100))
BEGIN
  START TRANSACTION;
  UPDATE shipments SET current_status=p_status,
    delivered_at=CASE WHEN p_status='Delivered' THEN NOW() ELSE delivered_at END
  WHERE shipment_id=p_shipment_id;
  INSERT INTO shipment_tracking(shipment_id,status,event_time,location,remarks)
  VALUES(p_shipment_id,p_status,NOW(),p_location,'Updated using procedure');
  COMMIT;
END$$

CREATE PROCEDURE sp_transfer_stock(IN p_product_id BIGINT UNSIGNED,IN p_from INT UNSIGNED,IN p_to INT UNSIGNED,IN p_quantity INT)
BEGIN
  IF p_quantity<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Transfer quantity must be positive'; END IF;
  START TRANSACTION;
  SELECT quantity_available FROM warehouse_inventory WHERE warehouse_id=p_from AND product_id=p_product_id FOR UPDATE;
  UPDATE warehouse_inventory SET quantity_available=quantity_available-p_quantity WHERE warehouse_id=p_from AND product_id=p_product_id;
  UPDATE warehouse_inventory SET quantity_available=quantity_available+p_quantity WHERE warehouse_id=p_to AND product_id=p_product_id;
  INSERT INTO inventory_movements(warehouse_id,product_id,movement_type,quantity_change,reference_type,notes)
  VALUES(p_from,p_product_id,'TRANSFER_OUT',-p_quantity,'WAREHOUSE_TRANSFER','Stock transfer'),
        (p_to,p_product_id,'TRANSFER_IN',p_quantity,'WAREHOUSE_TRANSFER','Stock transfer');
  COMMIT;
END$$

CREATE PROCEDURE sp_process_return(IN p_order_id BIGINT UNSIGNED,IN p_product_id BIGINT UNSIGNED,IN p_reason VARCHAR(30))
BEGIN
  DECLARE v_price DECIMAL(12,2); DECLARE v_warehouse INT UNSIGNED;
  SELECT unit_price,warehouse_id INTO v_price,v_warehouse FROM order_items WHERE order_id=p_order_id AND product_id=p_product_id;
  START TRANSACTION;
  INSERT INTO returns(order_id,product_id,quantity,return_date,reason,return_status,refund_amount)
  VALUES(p_order_id,p_product_id,1,NOW(),p_reason,'Received',v_price);
  UPDATE warehouse_inventory SET quantity_available=quantity_available+1 WHERE warehouse_id=v_warehouse AND product_id=p_product_id;
  COMMIT;
END$$

CREATE PROCEDURE sp_monthly_sales_report(IN p_year INT,IN p_month INT)
BEGIN
  SELECT DATE(order_date) sales_date,COUNT(*) orders,ROUND(SUM(total_amount),2) revenue,ROUND(AVG(total_amount),2) average_order_value
  FROM orders WHERE YEAR(order_date)=p_year AND MONTH(order_date)=p_month AND order_status<>'Cancelled'
  GROUP BY DATE(order_date) ORDER BY sales_date;
END$$

CREATE PROCEDURE sp_restock_low_inventory(IN p_warehouse_id INT UNSIGNED,IN p_restock_quantity INT)
BEGIN
  UPDATE warehouse_inventory wi JOIN products p USING(product_id)
  SET wi.quantity_available=wi.quantity_available+p_restock_quantity,wi.last_restocked_at=NOW()
  WHERE wi.warehouse_id=p_warehouse_id AND wi.quantity_available<=p.reorder_level;
END$$
DELIMITER ;
