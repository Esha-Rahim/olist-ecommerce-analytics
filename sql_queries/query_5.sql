SELECT 
    review_score,
    COUNT(review_id) AS total_reviews,
    ROUND((COUNT(review_id) * 100.0 / (SELECT COUNT(*) FROM order_reviews)), 2) AS percentage_of_total
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;