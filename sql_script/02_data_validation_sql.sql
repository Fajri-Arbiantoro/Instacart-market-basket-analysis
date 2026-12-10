-- 02_data_validation_sql

USE Instacart_Analysis;
GO

SELECT 'aisles' AS table_name, COUNT(*) AS total_rows
FROM aisles

UNION ALL

SELECT 'departments', COUNT(*)
FROM departments

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_products_train', COUNT(*)
FROM order_products_train;

SELECT
    COUNT(*) AS total_orders,
    COUNT(days_since_prior_order) AS non_null_days,
    COUNT(*) - COUNT(days_since_prior_order) AS null_days
FROM orders;

SELECT COUNT(*) AS unmatched_products
FROM order_products_train op
LEFT JOIN products p
    ON op.product_id = p.product_id
WHERE p.product_id IS NULL;

SELECT COUNT(*) AS unmatched_orders
FROM order_products_train op
LEFT JOIN orders o
    ON op.order_id = o.order_id
WHERE o.order_id IS NULL;