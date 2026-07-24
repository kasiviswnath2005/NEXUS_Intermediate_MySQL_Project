USE nexus_intermediate;
SELECT p.payment_id,p.order_id,o.customer_id,p.amount,p.payment_status,
JSON_UNQUOTE(JSON_EXTRACT(p.risk_details,'$.ip_risk')) ip_risk
FROM payments p JOIN orders o USING(order_id)
WHERE p.payment_status='Failed' OR p.amount>50000 OR JSON_EXTRACT(p.risk_details,'$.ip_risk')>=85;
