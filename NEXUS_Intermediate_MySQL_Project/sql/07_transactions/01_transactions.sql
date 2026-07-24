USE nexus_intermediate;
-- Example 1: rollback
START TRANSACTION;
UPDATE customers SET loyalty_points=loyalty_points+100 WHERE customer_id=1;
ROLLBACK;

-- Example 2: savepoint
START TRANSACTION;
UPDATE warehouse_inventory SET quantity_available=quantity_available-2 WHERE warehouse_id=1 AND product_id=1;
SAVEPOINT stock_updated;
UPDATE customers SET loyalty_points=loyalty_points+50 WHERE customer_id=1;
ROLLBACK TO SAVEPOINT stock_updated;
COMMIT;

-- Example 3: row-level lock used during stock reservation
START TRANSACTION;
SELECT quantity_available FROM warehouse_inventory
WHERE warehouse_id=1 AND product_id=1 FOR UPDATE;
UPDATE warehouse_inventory SET quantity_reserved=quantity_reserved+1
WHERE warehouse_id=1 AND product_id=1 AND quantity_available-quantity_reserved>=1;
COMMIT;

-- ACID explanation:
-- Atomicity: all statements commit together or roll back.
-- Consistency: constraints and triggers prevent invalid inventory.
-- Isolation: FOR UPDATE prevents another transaction changing the same row simultaneously.
-- Durability: committed InnoDB changes survive database restart.
