SELECT
  COUNT(*) AS delivered_orders,
  COUNT(on_time) AS eligible_orders,
  COUNTIF(on_time IS NULL) AS missing_dates,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(on_time), COUNT(on_time)), 2) AS on_time_pct
FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_orders`
WHERE order_status = 'delivered';

SELECT
  IF(on_time, 'On time or early', 'Late') AS delivery_group,
  COUNT(*) AS delivered_orders,
  COUNT(order_rating) AS reviewed_orders,
  ROUND(100 * SAFE_DIVIDE(COUNT(order_rating), COUNT(*)), 2) AS review_coverage_pct,
  ROUND(AVG(order_rating), 2) AS avg_review_score
FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_orders`
WHERE order_status = 'delivered' AND on_time IS NOT NULL
GROUP BY delivery_group
ORDER BY delivered_orders DESC;
