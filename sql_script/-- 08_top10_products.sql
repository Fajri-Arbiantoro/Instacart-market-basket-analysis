-- Which 10 individuals product have the highest purchasing activity

-- Validate rows
SELECT
    COUNT(*) AS total_rows
FROM order_products_train

SELECT 
    COUNT (*) AS total_rows
FROM order_products_train AS pt             -- both count is equal at 1384617
INNER JOIN products AS p
ON pt.product_id = p.product_id;

-- Join order product train to products
SELECT
    pt.product_id,
    p.product_name
FROM order_products_train AS pt
INNER JOIN products AS p  
ON pt.product_id = p.product_id;

-- Count purchase entries per product
-- The purchase entry means how many times each individuals product appears or purchased 
SELECT
    p.product_name,
    COUNT (*) AS total_purchases
FROM order_products_train AS pt
INNER JOIN products AS p  
ON pt.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_purchases DESC;

-- The top 10 products
SELECT TOP 10
    p.product_name,
    COUNT (*) AS total_purchases
FROM order_products_train AS pt
INNER JOIN products AS p  
ON pt.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_purchases DESC;

-- Check for tie rank
-- There is no tie at rank 10, as the tenth ranked products has more purchase entries (5546) than the eleventh ranked product (4966)


/* These analysis of popular products may require attention from merchandising and inventory teams to ensure
sufficient stock availability */


