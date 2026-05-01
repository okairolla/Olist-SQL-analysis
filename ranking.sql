WITH seller_revenue AS (
    SELECT 
        s.seller_state,
        s.seller_id,
        SUM(oi.price) AS revenue
    FROM sellers s
    JOIN order_items oi ON s.seller_id = oi.seller_id
    GROUP BY s.seller_state, s.seller_id
),
ranked AS (
    SELECT 
        seller_state,
        seller_id,
        revenue,
        RANK() OVER (PARTITION BY seller_state ORDER BY revenue DESC) AS rank_in_state
    FROM seller_revenue
)
SELECT seller_state, seller_id, ROUND(revenue::numeric, 2) AS revenue, rank_in_state
FROM ranked
WHERE rank_in_state <= 3
ORDER BY seller_state, rank_in_state;