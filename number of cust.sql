WITH customer_orders AS (
    SELECT 
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS num_orders
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT 
    CASE 
        WHEN num_orders = 1 THEN '1 order (one-time)'
        WHEN num_orders = 2 THEN '2 orders'
        WHEN num_orders BETWEEN 3 AND 5 THEN '3-5 orders'
        ELSE '6+ orders'
    END AS customer_segment,
    COUNT(*) AS num_customers
FROM customer_orders
GROUP BY customer_segment
ORDER BY num_customers DESC;