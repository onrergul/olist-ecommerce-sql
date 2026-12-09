# Olist E-commerce Analysis with SQL

How concentrated were sales, how did customer ratings vary with delivery performance, and how often did customers order again? This analysis uses Google BigQuery and the Brazilian E-Commerce Public Dataset by Olist.

## Findings

| Question | Result |
| --- | --- |
| Sales concentration | Across 96,478 delivered orders, merchandise value totaled R$13,221,498.11, averaging R$137.04 per order. The ten highest-value categories accounted for 62.43%. |
| Delivery and ratings | Of 96,470 delivered orders with both dates available, 93.23% arrived by the estimated calendar date. Orders delivered on time or early averaged 4.29/5 across 89,443 reviewed orders. Late deliveries averaged 2.27/5 across 6,381 reviewed orders. |
| Repeat purchases | Of 93,358 customers with a delivered order, 2,801 had at least two delivered orders during the observation period (3.00%). |

[View the case study presentation (PPTX, Turkish)](presentation/olist-case-study-TR.pptx)

**Operational implication.** Investigate sellers with both high order volume and a high share of missed delivery dates. The 2.02-point rating gap is an observed association. A seller-level investigation should also consider carrier performance and delivery routes.

## Reproduce in BigQuery

1. Obtain the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). Create a BigQuery dataset in a project where you can create views.
2. Import the CSVs below with their header row. Use STRING for identifiers and status, TIMESTAMP for the two delivery dates, numeric types for price and review score, and STRING for category. Keep the same timestamp interpretation for both delivery columns. Blank dates must load as NULL.
3. In the SQL files replace every occurrence of `YOUR_PROJECT.YOUR_DATASET` with your destination. Run the files individually in numerical order using GoogleSQL. The first creates or updates a dedicated view named `portfolio_orders`; subsequent files only read data. Each SELECT in a multi-query file produces its own result.

| CSV | BigQuery table |
| --- | --- |
| olist_orders_dataset.csv | raw_olist_orders_dataset |
| olist_order_items_dataset.csv | raw_olist_order_items_dataset |
| olist_customers_dataset.csv | raw_olist_customers_dataset |
| olist_order_reviews_dataset.csv | raw_olist_order_reviews_dataset |
| olist_products_dataset.csv | raw_olist_products_dataset |

| File | Purpose |
| --- | --- |
| [01_order_view.sql](sql/01_order_view.sql) | Aggregate items and reviews before joining them to orders. |
| [02_quality_checks.sql](sql/02_quality_checks.sql) | Check order uniqueness, missing keys, merchandise value and denominators. |
| [03_sales.sql](sql/03_sales.sql) | Calculate delivered order value and rank categories independently for each scope. |
| [04_delivery.sql](sql/04_delivery.sql) | Count eligible orders, compare delivery groups and report review coverage. |
| [05_repeat.sql](sql/05_repeat.sql) | Compare repeat purchase rates for all orders and delivered orders. |

## Metric definitions and checks

- Each row in the view represents one order. Expected: 99,441 rows, 99,441 distinct orders, no missing customer keys, and 775 orders without item records. All 775 were outside the delivered group.
- Merchandise value is the sum of item prices in Brazilian reais (BRL), excluding freight. It measures the value of goods ordered. Olist's commission or profit cannot be inferred from this amount.
- Average merchandise value is R$136.68 across all recorded orders, R$137.75 across orders with items, and R$137.04 across delivered orders. All-status merchandise value is R$13,591,643.70.
- An order is on time when its delivery date is on or before its estimated date. Eight delivered orders lack a required date. Review coverage is 99.45% for on-time or early orders and 97.66% for late orders. Each reviewed order has equal weight, including orders with multiple reviews.
- Repeat purchases use customer_unique_id. Customers entering near the end of the dataset have less time to return. The rate measures observed repeat purchasing over the available period.

Analysis by Onur Ergül.
