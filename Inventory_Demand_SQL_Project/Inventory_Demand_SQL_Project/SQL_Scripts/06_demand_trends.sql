SELECT c.category_name, STRFTIME('%Y-%m',so.order_date) AS sales_month,
       SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM categories c
JOIN products p ON p.category_id=c.category_id
JOIN order_items oi ON oi.product_id=p.product_id
JOIN sales_orders so ON so.order_id=oi.order_id
GROUP BY c.category_name, STRFTIME('%Y-%m',so.order_date)
ORDER BY sales_month,c.category_name;
