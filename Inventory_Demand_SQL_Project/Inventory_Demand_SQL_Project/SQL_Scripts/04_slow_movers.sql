WITH latest AS (SELECT MAX(DATE(order_date)) AS max_date FROM sales_orders),
sales_30d AS (
 SELECT oi.product_id, SUM(oi.quantity) AS units_sold
 FROM order_items oi JOIN sales_orders so ON oi.order_id=so.order_id
 CROSS JOIN latest l
 WHERE DATE(so.order_date) >= DATE(l.max_date, '-29 days')
 GROUP BY oi.product_id
)
SELECT p.product_id, p.product_name, COALESCE(s.units_sold,0) AS units_sold_last_30_days
FROM products p LEFT JOIN sales_30d s ON p.product_id=s.product_id
WHERE COALESCE(s.units_sold,0) <= 5
ORDER BY units_sold_last_30_days, p.product_name;
