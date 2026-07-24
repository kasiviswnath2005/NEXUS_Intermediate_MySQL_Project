USE nexus_intermediate;
DELIMITER $$
CREATE FUNCTION fn_order_total(p_order_id BIGINT UNSIGNED)
RETURNS DECIMAL(14,2) READS SQL DATA
BEGIN
  DECLARE v_total DECIMAL(14,2);
  SELECT total_amount INTO v_total FROM orders WHERE order_id=p_order_id;
  RETURN COALESCE(v_total,0);
END$$

CREATE FUNCTION fn_customer_clv(p_customer_id BIGINT UNSIGNED)
RETURNS DECIMAL(14,2) READS SQL DATA
BEGIN
  DECLARE v_clv DECIMAL(14,2);
  SELECT COALESCE(SUM(total_amount),0) INTO v_clv FROM orders
  WHERE customer_id=p_customer_id AND order_status<>'Cancelled';
  RETURN v_clv;
END$$

CREATE FUNCTION fn_customer_segment(p_customer_id BIGINT UNSIGNED)
RETURNS VARCHAR(30) READS SQL DATA
BEGIN
  DECLARE v_orders INT DEFAULT 0; DECLARE v_value DECIMAL(14,2) DEFAULT 0; DECLARE v_days INT DEFAULT 9999;
  SELECT COUNT(*),COALESCE(SUM(total_amount),0),COALESCE(DATEDIFF(CURDATE(),MAX(order_date)),9999)
  INTO v_orders,v_value,v_days FROM orders WHERE customer_id=p_customer_id AND order_status<>'Cancelled';
  RETURN CASE WHEN v_value>=50000 AND v_days<=90 THEN 'Champion'
              WHEN v_orders>=5 AND v_days<=180 THEN 'Loyal'
              WHEN v_days>365 THEN 'At Risk'
              WHEN v_orders=1 THEN 'New Customer' ELSE 'Regular' END;
END$$
DELIMITER ;
