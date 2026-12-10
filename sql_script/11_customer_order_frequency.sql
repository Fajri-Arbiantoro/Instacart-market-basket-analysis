-- 11_customer_order_frequency
-- How many orders does each customer place?

-- Validate COUNT(*)

SELECT
    COUNT(*),
    COUNT(DISTINCT order_id)
FROM orders;

-- both show the exact same number, 3,421,083

-- Record 
SELECT 
    COUNT(DISTINCT user_id)
FROM orders;            -- 206,209

-- TOP 10 customers with most orders

SELECT TOP 10
    user_id,
    COUNT(user_id) AS total_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC;         -- top 10 ties as there are 1374 customers have 100 orders 

-- Using per customer as subquery

SELECT
    total_orders,
    COUNT(*) AS number_of_customers
FROM (
    SELECT 
    user_id,
    COUNT(user_id) AS total_orders
FROM orders
GROUP BY user_id
) AS customer_orders
GROUP BY total_orders
ORDER BY total_orders ASC;

-- Check number_of_customers across all rows adds up to distinct customer count

SELECT 
    SUM(number_of_customers)
FROM (
    SELECT
    total_orders,
    COUNT(*) AS number_of_customers
FROM (
    SELECT 
    user_id,
    COUNT(user_id) AS total_orders
FROM orders
GROUP BY user_id
) AS customer_orders
GROUP BY total_orders
) AS frequency_distribution;

-- result 206,209 the same result with COUNT(DISTINCT user_id)

/* Four orders is the most common ordering frequency among customers and generally
the number of customers decreases as the ordering frequency increases, although an unusual
spike occurs at 100 orders, with 1,374 customers compared to 99 orders with 47 customers.
One limitation is this dataset caps orders at 100 orders, so there might be customers
who placed an order more than 100,  all of them are counted in the 100 category */