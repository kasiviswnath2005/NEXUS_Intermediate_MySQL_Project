USE nexus_intermediate;
SELECT * FROM vw_delivery_performance ORDER BY on_time_percentage DESC;
SELECT warehouse_id,COUNT(*) shipments FROM shipments GROUP BY warehouse_id ORDER BY shipments DESC;
