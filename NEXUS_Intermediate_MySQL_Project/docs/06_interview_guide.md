# Interview Guide
1. **Why separate orders and order_items?** One order can contain many products. The design avoids repeating order-level details and supports a many-product transaction.
2. **Why store unit price in order_items?** It preserves the historical price paid even when the catalogue price changes later.
3. **How is profit estimated?** Sum line revenue minus historical unit cost, discounts, shipping cost, and refunds where applicable.
4. **What is a composite key?** A key made from multiple columns. warehouse_inventory uses warehouse_id and product_id because the pair identifies one stock row.
5. **Why use indexes?** They reduce rows scanned for common filters, joins, sorting, and grouping, but too many indexes slow writes.
6. **What is a window function?** It calculates across related rows without collapsing them, such as rank, running total, and moving average.
7. **How is churn identified?** The project uses explainable inactivity rules based on days since the last order.
8. **Is fraud detection machine learning?** No. It uses SQL rules such as failed payments, high IP risk, high-value first orders, and unusual returns.
9. **How does a transaction protect stock transfer?** Both warehouse updates commit together; an error rolls back both.
10. **How did you optimize queries?** Composite indexes, sargable date filters, EXPLAIN ANALYZE, and prebuilt views for reusable logic.
