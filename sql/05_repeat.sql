WITH customers AS (
  SELECT
    customer_unique_id,
    COUNT(*) AS orders,
    COUNTIF(order_status = 'delivered') AS delivered_orders
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_orders`
  WHERE customer_unique_id IS NOT NULL
  GROUP BY customer_unique_id
)
SELECT
  COUNT(*) AS all_customers,
  COUNTIF(orders >= 2) AS repeat_customers_all,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(orders >= 2), COUNT(*)), 2) AS repeat_pct_all,
  COUNTIF(delivered_orders >= 1) AS customers_with_delivery,
  COUNTIF(delivered_orders >= 2) AS repeat_customers_delivered,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(delivered_orders >= 2), COUNTIF(delivered_orders >= 1)), 2) AS repeat_pct_delivered
FROM customers;
