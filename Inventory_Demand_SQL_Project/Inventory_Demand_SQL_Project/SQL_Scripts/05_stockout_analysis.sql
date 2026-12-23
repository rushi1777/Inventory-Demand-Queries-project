SELECT p.product_id, p.product_name, o.outlet_id, o.outlet_name,
       COUNT(*) AS stockout_days
FROM inventory_daily i
JOIN products p ON p.product_id=i.product_id
JOIN outlets o ON o.outlet_id=i.outlet_id
WHERE i.closing_stock=0
GROUP BY p.product_id,p.product_name,o.outlet_id,o.outlet_name
ORDER BY stockout_days DESC, o.outlet_name;
