-- 10_demand_by_aisle
-- How does purchasing activity vary across grocery aisles?

-- Original row count
SELECT COUNT(*)
FROM order_products_train;

-- Row count after joining
SELECT COUNT(*)
FROM order_products_train AS pt
LEFT JOIN products AS p
    ON pt.product_id = p.product_id
LEFT JOIN aisles AS a
    ON p.aisle_id = a.aisle_id;

-- both returned 1,384,617

-- Purchasing activity by aisle
SELECT
    a.aisle,
    COUNT(*) AS total_purchases,
    COUNT(DISTINCT pt.product_id) AS products_sold,
    ROUND(COUNT(*) * 1.0 /COUNT(DISTINCT pt.product_id),1) AS purchases_per_product
FROM order_products_train AS pt  
LEFT JOIN products AS p  
    ON pt.product_id = p.product_id
LEFT JOIN aisles AS a   
    ON p.aisle_id = a.aisle_id
GROUP BY a.aisle
HAVING COUNT(DISTINCT pt.product_id) >= 50
ORDER BY ROUND(COUNT(*) * 1.0 /COUNT(DISTINCT pt.product_id),1) DESC;


-- Additional, top 5 lowest purchase per product by aisle
SELECT TOP 5
    a.aisle,
    COUNT(*) AS total_purchases,
    COUNT(DISTINCT pt.product_id) AS products_sold,
    ROUND(COUNT(*) * 1.0 /COUNT(DISTINCT pt.product_id),1) AS purchases_per_product
FROM order_products_train AS pt  
LEFT JOIN products AS p  
    ON pt.product_id = p.product_id
LEFT JOIN aisles AS a   
    ON p.aisle_id = a.aisle_id
GROUP BY a.aisle
HAVING COUNT(DISTINCT pt.product_id) >= 50
ORDER BY ROUND(COUNT(*) * 1.0 /COUNT(DISTINCT pt.product_id),1) ASC;

/*fresh fruits is the highest purchase per product aisle at 443.9 purchase per product followed by fresh vegetables
 which has slightly higher total purchases but one third lower
 the purchase per product at 289.1, and the lowest top 5 with range of 3 - 3.6, 4/5 belongs to personal care.
 However the limitation is this average might hide the differences on each product performance, an average only represent
 the overall group (aisle) not the individual observations within that group */