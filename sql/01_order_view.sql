CREATE OR REPLACE VIEW `YOUR_PROJECT.YOUR_DATASET.portfolio_orders` AS
WITH items AS (
  SELECT order_id, COUNT(*) AS item_count, SUM(price) AS item_value
  FROM `YOUR_PROJECT.YOUR_DATASET.raw_olist_order_items_dataset`
  GROUP BY order_id
),
reviews AS (
  SELECT order_id, AVG(review_score) AS order_rating
  FROM `YOUR_PROJECT.YOUR_DATASET.raw_olist_order_reviews_dataset`
  GROUP BY order_id
)
SELECT
  o.order_id,
  c.customer_unique_id,
  o.order_status,
  COALESCE(i.item_count, 0) AS item_count,
  COALESCE(i.item_value, 0) AS item_value,
  DATE(o.order_delivered_customer_date) <= DATE(o.order_estimated_delivery_date) AS on_time,
  r.order_rating
FROM `YOUR_PROJECT.YOUR_DATASET.raw_olist_orders_dataset` AS o
LEFT JOIN items AS i USING (order_id)
LEFT JOIN reviews AS r USING (order_id)
LEFT JOIN `YOUR_PROJECT.YOUR_DATASET.raw_olist_customers_dataset` AS c
  ON o.customer_id = c.customer_id;
