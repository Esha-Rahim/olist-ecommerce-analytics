SELECT 
    payment_type,
    COUNT(order_id) AS transaction_count,
    ROUND(SUM(payment_value), 2) AS total_processed,
    ROUND(AVG(payment_installments), 1) AS avg_installments
FROM order_payments
GROUP BY payment_type
ORDER BY total_processed DESC;