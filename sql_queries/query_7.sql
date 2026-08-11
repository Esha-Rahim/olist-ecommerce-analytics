SELECT 
    o.customer_id,
    oi.order_id,
    ROUND(SUM(oi.price), 2) AS order_value,
    ROW_NUMBER() OVER(PARTITION BY o.customer_id ORDER BY SUM(oi.price) DESC) AS order_value_rank
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
GROUP BY o.customer_id, oi.order_id
LIMIT 10;