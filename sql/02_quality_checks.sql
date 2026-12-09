SELECT
  COUNT(*) AS table_rows,
  COUNT(DISTINCT order_id) AS distinct_orders,
  COUNTIF(customer_unique_id IS NULL) AS missing_customer_keys,
  COUNTIF(item_count = 0) AS orders_without_items,
  COUNTIF(item_count = 0 AND order_status = 'delivered') AS delivered_without_items,
  ROUND(SUM(item_value), 2) AS merchandise_value_brl,
  ROUND(AVG(item_value), 2) AS avg_value_all_orders_brl,
  ROUND(AVG(IF(item_count > 0, item_value, NULL)), 2) AS avg_value_orders_with_items_brl
FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_orders`;
