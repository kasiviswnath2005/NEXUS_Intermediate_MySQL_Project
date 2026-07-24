USE nexus_intermediate;
SELECT a.product_id product_a,b.product_id product_b,COUNT(*) together_count
FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id
GROUP BY a.product_id,b.product_id HAVING COUNT(*)>=3
ORDER BY together_count DESC LIMIT 25;
