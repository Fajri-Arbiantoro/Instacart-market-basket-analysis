-- 06_purchases_by_department
-- which department has the most products purchased

SELECT 
    d.department,
    COUNT (*) AS total_purchased
FROM order_products_train AS pt
LEFT JOIN products AS p
ON pt.product_id = p.product_id
LEFT JOIN departments AS d
ON p.department_id = d.department_id
GROUP BY d.department
ORDER BY total_purchased DESC;

/* This analysis helps the business understand the total purchasing activity across different product departments.
The results show that Produce has the highest number of purchases, with 409,087 purchases, 
followed by Dairy & Eggs with 217,051 purchases. These findings indicate that Produce and Dairy & Eggs experience 
the highest purchasing activity among the departments analyzed. This information could help the 
business identify which departments may require closer inventory monitoring and better stock planning to 
reduce the risk of product shortages. However, high purchasing activity alone does not confirm that a 
department experiences frequent stock shortages. Additional inventory and stock availability 
data would be needed to support that conclusion */

