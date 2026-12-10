-- 05_products_by_department
-- which product department has the most product

SELECT
    d.department,
    COUNT (*) AS total_products
FROM products AS p  
LEFT JOIN departments AS d
ON p.department_id = d.department_id
GROUP BY d.department
ORDER BY total_products DESC;

/* This analysis helps the business understand the range of product variety available across different departments.
The results show that Personal Care has the largest product assortment, with 6,563 products,
followed by Snacks with 6,264 products. However, having the largest number of products does not 
necessarily mean that a department generates the most sales or profit. This analysis only measures product variety, 
not purchasing activity or financial performance. Additional analysis would be required to determine 
which departments perform best in terms of sales and profitability. Nevertheless, these findings provide an 
overview of how product variety is distributed across departments */