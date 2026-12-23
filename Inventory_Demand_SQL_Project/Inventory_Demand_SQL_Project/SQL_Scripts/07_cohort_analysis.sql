WITH first_order AS (
 SELECT customer_id, MIN(STRFTIME('%Y-%m',order_date)) AS cohort_month
 FROM sales_orders GROUP BY customer_id
),
activity AS (
 SELECT DISTINCT so.customer_id, STRFTIME('%Y-%m',so.order_date) AS activity_month,
        f.cohort_month
 FROM sales_orders so JOIN first_order f ON f.customer_id=so.customer_id
),
cohort_activity AS (
 SELECT cohort_month,activity_month,
        (CAST(SUBSTR(activity_month,1,4) AS INTEGER)-CAST(SUBSTR(cohort_month,1,4) AS INTEGER))*12
        + CAST(SUBSTR(activity_month,6,2) AS INTEGER)-CAST(SUBSTR(cohort_month,6,2) AS INTEGER)
          AS month_number,
        COUNT(DISTINCT customer_id) AS active_customers
 FROM activity GROUP BY cohort_month,activity_month
),
cohort_size AS (
 SELECT cohort_month,active_customers AS cohort_customers
 FROM cohort_activity WHERE month_number=0
)
SELECT a.cohort_month,a.month_number,s.cohort_customers,a.active_customers,
       ROUND(100.0*a.active_customers/s.cohort_customers,2) AS retention_percentage
FROM cohort_activity a JOIN cohort_size s ON s.cohort_month=a.cohort_month
ORDER BY a.cohort_month,a.month_number;
