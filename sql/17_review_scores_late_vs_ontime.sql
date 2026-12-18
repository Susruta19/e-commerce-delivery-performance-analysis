-- Q5: review scores, late vs on-time (score averaged per order first)
WITH order_review_avg AS (
    SELECT order_id, AVG(review_score) AS review_score
    FROM order_reviews
    GROUP BY order_id
)
SELECT
    d.is_late,
    COUNT(*) AS orders,
    COUNT(r.order_id) AS orders_with_review,
    ROUND(AVG(r.review_score), 2) AS avg_score,
    ROUND(100.0 * COUNT(*) FILTER (WHERE r.review_score <= 2)
          / COUNT(r.order_id), 2) AS pct_low_scores
FROM delivered_orders d
LEFT JOIN order_review_avg r ON d.order_id = r.order_id
GROUP BY d.is_late;
-- Result: on time 89,936 orders, 4.29 avg, 9.23% low; late 6,534 orders, 2.27 avg, 62.36% low
