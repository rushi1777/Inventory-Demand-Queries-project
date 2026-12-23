WITH product_revenue AS (
 SELECT p.product_id, p.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
 FROM products p JOIN order_items oi ON p.product_id=oi.product_id
 GROUP BY p.product_id, p.product_name
),
ranked AS (
 SELECT *,
        SUM(revenue) OVER (ORDER BY revenue DESC, product_id) AS cumulative_revenue,
        SUM(revenue) OVER () AS total_revenue
 FROM product_revenue
)
SELECT product_id, product_name, ROUND(revenue,2) AS revenue,
       ROUND(100.0*cumulative_revenue/total_revenue,2) AS cumulative_percentage,
       CASE WHEN 100.0*cumulative_revenue/total_revenue <= 80 THEN 'A'
            WHEN 100.0*cumulative_revenue/total_revenue <= 95 THEN 'B'
            ELSE 'C' END AS abc_category
FROM ranked ORDER BY revenue DESC;
