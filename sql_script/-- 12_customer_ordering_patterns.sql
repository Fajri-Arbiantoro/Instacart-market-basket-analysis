-- 12_customer_ordering_patterns
-- How does ordering behavior vary among customers

-- Validation 
SELECT
    COUNT(*),
    COUNT(DISTINCT user_id)
FROM orders
WHERE days_since_prior_order IS NULL;

/* returns with the same result (206,209) it tells us that 
every customers has exactly one order record NULL days_since_prior_order */

-- Show min, max, avg of days_since_prior_order across all orders

SELECT 
    MIN(days_since_prior_order) AS minimum_days_between_orders,
    MAX(days_since_prior_order) AS maximum_days_between_orders,
    AVG(days_since_prior_order * 1.0) AS average_days_between_orders
FROM orders

-- Calculate total_orders and avg_days_between_orders

SELECT 
    user_id,
    COUNT(user_id) AS total_orders,
    AVG(days_since_prior_order * 1.0) AS average_days_between_orders
FROM orders
GROUP BY user_id;

/* Using that as a subquery, round avg_days_between_orders to a whole day 
and show number_of_customers and their average total_orders for each value */

SELECT
    COUNT(*) AS number_of_customers,
    AVG(total_orders * 1.0) AS avg_total_orders,
    ROUND(average_days_between_orders, 0) AS avg_days_between_orders
FROM(
    SELECT 
    user_id,
    COUNT(user_id) AS total_orders,
    AVG(days_since_prior_order * 1.0) AS average_days_between_orders
FROM orders
GROUP BY user_id
) AS customer_pattern
GROUP BY ROUND(average_days_between_orders, 0)
ORDER BY avg_days_between_orders


/* Customers with shorter average intervals between orders generally show higher ordering frequency,
although the relationship is not entirely linear. Customers with average intervals between 2-3 days
have the highest average total orders. One limitation is the dataset caps 30 days maximum interval, 
meaning we cant distinguish customers whose actual gaps were 30 days from whose gaps may exceeded 30 days */