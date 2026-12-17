SELECT
    p.category,
    SUM(o.total_revenue_gbp) AS total_revenue,
    COUNT(o.order_id) AS total_orders,
    COUNT(CASE
        WHEN o.order_status = 'Returned'
        THEN o.order_id
    END) AS returned_orders,
    ROUND(
        COUNT(CASE
            WHEN o.order_status = 'Returned'
            THEN o.order_id
        END) * 1.0 / COUNT(o.order_id),
        3
    ) AS return_rate
FROM orders o
LEFT JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category;