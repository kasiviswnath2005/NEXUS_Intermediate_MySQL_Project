# Normalization
## 1NF
Every column stores one atomic value. Repeating products are not stored as product1, product2, and product3 inside orders; they are separate rows in order_items.

## 2NF
Tables with composite keys, such as order_items and warehouse_inventory, store attributes that depend on the complete key. Quantity in order_items depends on both order_id and product_id.

## 3NF
Customer address, product category, supplier, warehouse, and payment details are placed in their own tables. An order stores foreign keys rather than repeating descriptive data.

## BCNF
Most business tables satisfy BCNF because every determinant is a candidate key. Practical snapshots such as unit_cost and unit_price are intentionally stored in order_items so historical profit does not change when product prices change later.
