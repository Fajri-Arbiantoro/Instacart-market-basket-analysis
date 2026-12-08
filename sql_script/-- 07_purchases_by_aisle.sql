-- 07_purchases_by_aisle
-- Which aisle generates the most product purchases

SELECT
    a.aisle,
    COUNT (*) AS product_purchase
FROM aisles AS a
LEFT JOIN products as p  
ON a.aisle_id = p.aisle_id
LEFT JOIN order_products_train AS pt  
ON p.product_id = pt.product_id
GROUP BY a.aisle
ORDER BY product_purchase DESC;

/* This analysis helps the business identify which aisles experience the highest purchasing activity.
The results show that Fresh Vegetables has the highest number of product purchases, 
with 150,657 purchases, closely followed by Fresh Fruits with 150,516 purchases.
These findings are consistent with the previous department-level analysis, 
where Produce ranked first in total purchasing activity. The top three aisles by purchasing activity 
are Fresh Vegetables, Fresh Fruits, and Packaged Produce, all of which belong to the Produce department.
This suggests that purchasing activity within the Produce department is concentrated in these aisles. 
The business could use this information to prioritize inventory monitoring and 
stock planning for these product categories */
