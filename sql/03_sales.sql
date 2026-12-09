SELECT
  COUNT(*) AS delivered_orders,
  ROUND(SUM(item_value), 2) AS merchandise_value_brl,
  ROUND(AVG(item_value), 2) AS avg_merchandise_value_brl
FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_orders`
WHERE order_status = 'delivered';

WITH categories AS (
  SELECT
    COALESCE(p.product_category_name, 'uncategorized') AS category,
    SUM(i.price) AS all_value,
    SUM(IF(o.order_status = 'delivered', i.price, 0)) AS delivered_value
  FROM `YOUR_PROJECT.YOUR_DATASET.raw_olist_order_items_dataset` AS i
  JOIN `YOUR_PROJECT.YOUR_DATASET.portfolio_orders` AS o USING (order_id)
  LEFT JOIN `YOUR_PROJECT.YOUR_DATASET.raw_olist_products_dataset` AS p USING (product_id)
  GROUP BY category
),
ranked AS (
  SELECT *,
    ROW_NUMBER() OVER (ORDER BY all_value DESC, category) AS all_rank,
    ROW_NUMBER() OVER (ORDER BY delivered_value DESC, category) AS delivered_rank
  FROM categories
)
SELECT
  ROUND(SUM(all_value), 2) AS all_item_value_brl,
  ROUND(100 * SAFE_DIVIDE(SUM(IF(all_rank <= 10, all_value, 0)), SUM(all_value)), 2) AS top_10_pct_all,
  ROUND(SUM(delivered_value), 2) AS delivered_item_value_brl,
  ROUND(100 * SAFE_DIVIDE(SUM(IF(delivered_rank <= 10, delivered_value, 0)), SUM(delivered_value)), 2) AS top_10_pct_delivered
FROM ranked;
