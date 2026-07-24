USE nexus_intermediate;
SELECT * FROM vw_inventory_status WHERE stock_status<>'Healthy' ORDER BY stock_status,quantity_available;
SELECT warehouse_name,SUM(quantity_available) total_units FROM vw_inventory_status GROUP BY warehouse_name;
