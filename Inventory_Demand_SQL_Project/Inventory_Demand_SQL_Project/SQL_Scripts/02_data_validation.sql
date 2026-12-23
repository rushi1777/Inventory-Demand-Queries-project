SELECT 'outlets' AS table_name, COUNT(*) AS row_count FROM outlets
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'sales_orders', COUNT(*) FROM sales_orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'inventory_daily', COUNT(*) FROM inventory_daily;
SELECT order_id, COUNT(*) FROM sales_orders GROUP BY order_id HAVING COUNT(*) > 1;
SELECT * FROM order_items WHERE quantity <= 0;
SELECT oi.* FROM order_items oi LEFT JOIN products p
 ON oi.product_id=p.product_id WHERE p.product_id IS NULL;
SELECT COUNT(*) AS total_outlets FROM outlets;
