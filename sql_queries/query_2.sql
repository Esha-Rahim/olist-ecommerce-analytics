SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS transaction_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS unique_buyers,
    ROUND(SUM(oi.price), 2) AS gross_revenue,
    ROUND(SUM(oi.freight_value), 2) AS total_shipping_cost
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY transaction_month ASC;