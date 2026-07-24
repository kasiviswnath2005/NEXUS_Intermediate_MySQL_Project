USE nexus_intermediate;
SELECT * FROM vw_customer_lifetime_value ORDER BY net_clv DESC LIMIT 100;
SELECT customer_id,full_name,fn_customer_segment(customer_id) segment FROM customers LIMIT 500;
