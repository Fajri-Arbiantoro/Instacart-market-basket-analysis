-- PHASE 2 EDA

-- 03_orders_by_day
-- Which day has the highest number of orders

SELECT
    order_dow,
    COUNT (*) AS total_orders
FROM orders
GROUP BY order_dow
ORDER BY total_orders DESC;


/* This analysis helps to identidfy the busiest days of the week so the business can better prepare its operations.
The results show that day 0 has the highest number of orders, with 600,095 orders, followed by day 1 with 587,478 orders.
Based on the dataset's day-of-week convention, day 0 represents Sunday and day 1 represents Monday.
This suggest that Sunday and Monday experience the highest ordering activity, which could help business plan staffing,
inventory, and operational capacity accordingly */



