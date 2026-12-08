-- 04_order_by_hour
-- During which hours do cutomers placed the most order

SELECT 
    order_hour_of_day,
    COUNT (*) AS total_order
FROM orders 
GROUP BY order_hour_of_day
ORDER BY total_order DESC;

/* This analysis helps identify the busiest hours of the day so the business can 
better understand when customers are most active. The results show that 10 AM is the busiest hour, 
with 288,418 orders, followed by 11 AM with 284,728 orders. This suggests that customers tend to place more orders 
during the late morning, particularly before lunchtime. The high ordering activity 
during these hours could help the business plan its operational capacity and prepare inventory 
for products with higher demand, reducing the risk of stock shortages during peak ordering periods */