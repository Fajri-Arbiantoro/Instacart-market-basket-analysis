-- 13_reordering_behavior
-- Which products are frequently purchased again by customers?

-- Check rows
SELECT 
    COUNT(*)
FROM order_products_train;

SELECT 
    COUNT(*)
FROM order_products_train AS pt
INNER JOIN products AS p
ON pt.product_id = p.product_id;

-- Both rows exactly the same, 1,384,617

-- Validate reordered

SELECT 
    reordered,
    COUNT(*) AS count_of_reordered
FROM order_products_train
GROUP BY reordered;

-- Checked, only 0 and 1 found

-- For each product, show total_purchases, total_reorders and reorder_rate_pct (rounded to 1 decimal).

SELECT 
    p.product_id,
    p.product_name,
    COUNT(*) AS total_purchases,
    SUM(CAST(pt.reordered AS INT)) AS total_reorders,
    ROUND(SUM(CAST(pt.reordered AS float)) * 100 / COUNT(*), 1) AS reorder_rate_pct
FROM order_products_train AS pt  
LEFT JOIN products AS p
ON pt.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY p.product_id ASC;

-- Show the top 10 products by total_reorders

SELECT TOP 10
    p.product_id,
    p.product_name,
    COUNT(*) AS total_purchases,
    SUM(CAST(pt.reordered AS INT)) AS total_reorders,
    ROUND(SUM(CAST(pt.reordered AS float)) * 100 / COUNT(*), 1) AS reorder_rate_pct
FROM order_products_train AS pt  
LEFT JOIN products AS p
ON pt.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_reorders DESC, p.product_id ASC;
-- No ties in the top 10
/* product id is added as a secondary sorting condition to make 
results deterministic when two products have the same reorder count */

-- Show the top 10 products by reorder_rate_pct, using HAVING to keep products with at least 100 purchases.

SELECT TOP 10
    p.product_id,
    p.product_name,
    COUNT(*) AS total_purchases,
    SUM(CAST(pt.reordered AS INT)) AS total_reorders,
    ROUND(SUM(CAST(pt.reordered AS float)) * 100 / COUNT(*), 1) AS reorder_rate_pct
FROM order_products_train AS pt  
LEFT JOIN products AS p
ON pt.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(*) >= 100
ORDER BY reorder_rate_pct DESC, total_reorders DESC;
-- Rank 9 and 10 ties at 86.9%, the tie is rounded value, it might have different real rate

/* Banana has the highest total reorders at 16,557, followed by Bag of Organic Bananas at 13,362,
indicating strong repeat purchase demand for these products. The two ranking differs because
one prioritizes total reorder volume while the other one prioritizes reorder rate. Nine products
in the reorder rate ranking have fewer than 1,500 purchases, while Banana is the only product
appearing in both top 10 ranking, this demonstrates products with relatively low purchases volume
can have high reorder rates without generating the highest number of repeat purchase.
One limitation is that the analysis uses training dataset, so the findings may not represent the entire
Instacart dataset or the overall customer purchasing behavior */
