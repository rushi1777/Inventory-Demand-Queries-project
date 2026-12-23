
SELECT o.outlet_id,o.outlet_name,COUNT(DISTINCT so.order_id) AS total_orders,
       SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM outlets o JOIN sales_orders so ON so.outlet_id=o.outlet_id
JOIN order_items oi ON oi.order_id=so.order_id
GROUP BY o.outlet_id,o.outlet_name ORDER BY revenue DESC;

WITH latest_inventory AS (
 SELECT *, ROW_NUMBER() OVER (
   PARTITION BY outlet_id,product_id ORDER BY inventory_date DESC
 ) AS rn FROM inventory_daily
)
SELECT p.product_name,o.outlet_name,i.closing_stock,i.reorder_level
FROM latest_inventory i JOIN products p ON p.product_id=i.product_id
JOIN outlets o ON o.outlet_id=i.outlet_id
WHERE i.rn=1 AND i.closing_stock<=i.reorder_level
ORDER BY i.closing_stock;

SELECT p.product_name,SUM(oi.quantity) AS units_sold
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
GROUP BY p.product_id,p.product_name ORDER BY units_sold DESC LIMIT 10;

SELECT STRFTIME('%Y-%m',so.order_date) AS sales_month,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS monthly_revenue
FROM sales_orders so JOIN order_items oi ON oi.order_id=so.order_id
GROUP BY sales_month ORDER BY sales_month;
