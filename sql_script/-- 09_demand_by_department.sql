-- 09_demand_by_department

-- Which departments sell a lot from a small range products and which sell little from wide range of products

-- Validate rows
SELECT 
    COUNT (*) 
FROM order_products_train AS pt
LEFT JOIN products AS p
ON pt.product_id = p.product_id
LEFT JOIN departments AS d
ON p.department_id = d.department_id;

-- For each department, show total_purchase 

SELECT 
    d.department,
    COUNT(*) AS total_purchases
FROM order_products_train AS pt  
LEFT JOIN products AS p  
ON pt.product_id = p.product_id
LEFT JOIN departments AS d
ON p.department_id = d.department_id
GROUP BY d.department
ORDER BY COUNT(*) DESC;

-- For each department, show products_sold

SELECT 
    d.department,
    COUNT(*) AS total_purchases,
    COUNT(DISTINCT pt.product_id) AS products_sold
FROM order_products_train AS pt  
LEFT JOIN products AS p  
ON pt.product_id = p.product_id
LEFT JOIN departments AS d
ON p.department_id = d.department_id
GROUP BY d.department
ORDER BY  COUNT(*) DESC;

-- Purchase per product

SELECT 
    d.department,
    COUNT(*) AS total_purchases,
    COUNT(DISTINCT pt.product_id) AS products_sold,
    ROUND(COUNT(*) * 1.0 /COUNT(DISTINCT pt.product_id),1) AS purchases_per_product
FROM order_products_train AS pt  
LEFT JOIN products AS p  
ON pt.product_id = p.product_id
LEFT JOIN departments AS d
ON p.department_id = d.department_id
GROUP BY d.department
ORDER BY  COUNT(*) DESC;

/* Produce has the highest purchases per product and total purchase, meaning produce have
high demands with low varieties product and personal care show the opposite,
has wide range of product but low purchase per product. Missing and other should be check first
whether is a data quality issue or something else */