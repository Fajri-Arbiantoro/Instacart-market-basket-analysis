# Business Questions & Analytical Scope

## Project: Instacart Market Basket Analysis

## 1. Project Background

### Business Scenario

Imagine joining an online grocery retailer as a Junior Data Analyst. The company wants to better understand customer purchasing patterns, product demand, and shopping behavior.

The merchandising and operations teams need insights that can help them make better decisions regarding inventory planning, product availability, and customer shopping experiences.

As the assigned analyst, the responsibility is to explore the available purchasing data, answer business questions using SQL, and translate the results into meaningful business insights.

### Project Objectives

- Understand overall ordering patterns.
- Identify products and categories with high purchasing activity.
- Explore customer shopping behavior.
- Identify potential opportunities for operational improvements.
- Communicate findings through clear business insights and recommendations.

---

## 2. Analytical Questions & Assignments

The project consists of six analytical phases, covering data preparation, exploratory analysis, product demand, customer behavior, and business recommendations.

## Phase 1 — Data Preparation & Validation

**Objective:** Prepare the database and verify that the imported data is suitable for analysis.

### Assignment 01 — Database Setup

**Tasks:**

- Create the project database.
- Create the required tables.
- Define primary keys and foreign keys.
- Import the CSV datasets.

**Status:** Completed

### Assignment 02 — Data Validation

**Tasks:**

- Verify the row count of each table.
- Check missing values in relevant columns.
- Validate relationships between transaction records and product records.
- Identify unmatched records.

**Status:** Completed

---

## Phase 2 — Exploratory Data Analysis

**Objective:** Understand general ordering patterns and identify product departments and aisles with the highest product availability and purchasing activity.

### Assignment 03 — Orders by Day

**Business Question:**

Which day has the highest number of orders?

**Status:** Completed

### Assignment 04 — Orders by Hour

**Business Question:**

During which hours do customers place the most orders?

**Status:** Completed

### Assignment 05 — Product Distribution by Department

**Business Question:**

Which product department has the most products?

**Status:** Completed

### Assignment 06 — Purchasing Activity by Department

**Business Question:**

Which department has the most products purchased?

**Status:** Completed

### Assignment 07 — Purchasing Activity by Aisle

**Business Question:**

Which aisle generates the most product purchases?

**Status:** Completed

---

## Phase 3 — Product & Category Analysis

**Objective:** Identify products and categories that contribute significantly to purchasing activity.

### Assignment 08 — Top 10 Most Purchased Products

**Business Question:**

Which 10 individual products have the highest purchasing activity?

**Business Purpose:**

Identify popular products that may require closer attention from the merchandising and inventory teams.

**Analytical Requirements:**

- Validate the row count of `order_products_train` before and after joining it to `products`. Both counts must be equal.
- Join `order_products_train` to `products` using `product_id`.
- Display product names.
- Count purchase entries per product.
- Sort results from highest to lowest purchasing activity.
- Return the top 10 products using `TOP`.
- Define what one purchase entry means in this dataset through a SQL comment.
- Check for a tie at rank 10 and document the result.

**Deliverable:** `08_top10_products.sql` with a short business interpretation.

**Dataset Scope:** `order_products_train` only.

**Status:** Completed

### Assignment 09 — Product Demand Across Departments

**Business Question:**

Which departments sell a lot from a small range of products, and which sell little from a wide range of products?

**Business Purpose:**

Compare demand across departments against the breadth of products each one sells, so the merchandising team can see where shelf space is used well.

This extends Assignment 06, which only ranked departments by total purchases.

**Analytical Requirements:**

- Validate the row count after joining `order_products_train`, `products`, and `departments`. The result must remain 1,384,617.
- For each department, calculate:
  - `total_purchases` using `COUNT(*)`.
  - `products_sold` using `COUNT(DISTINCT product_id)`.
- Sort by total purchases in descending order.
- Confirm that the result contains 21 departments.
- Calculate `purchases_per_product`, rounded to one decimal place.
- Interpret the results in three sentences:
  1. Which departments stand out for high demand per product?
  2. Which departments have many products with low demand?
  3. What should the business do about the missing and other departments?

**Deliverable:** `09_demand_by_department.sql` with the results summarized in a comment.

**Dataset Scope:** `order_products_train` only.

**Status:** Completed

### Assignment 10 — Product Demand Across Aisles

**Business Question:**

How does purchasing activity vary across individual grocery aisles?

**Business Purpose:**

Compare demand per product across aisles, so the merchandising team can explore differences within the catalog.

This extends Assignment 07, which looked at total purchases by aisle.

**Analytical Requirements:**

- Validate the row count of `order_products_train` before and after joining it to `products` and `aisles`. Both counts must be 1,384,617.
- For each aisle, calculate:
  - `total_purchases`
  - `products_sold`
  - `purchases_per_product`, rounded to one decimal place.
- Use `HAVING` to retain aisles with at least 50 products sold.
- Sort by `purchases_per_product` in descending order.
- Interpret the results in three sentences:
  1. Which aisles have high demand per product?
  2. Which aisles have low demand per product?
  3. What is one limitation of the result?

**Deliverable:** `10_demand_by_aisle.sql` with the results summarized in a comment.

**Dataset Scope:** `order_products_train` only.

**Status:** Completed

---

## Phase 4 — Customer Shopping Behavior

**Objective:** Explore customer ordering patterns and understand how customers interact with the retailer.

### Assignment 11 — Customer Order Frequency

**Business Question:**

How many orders does each customer place?

**Business Purpose:**

Understand differences in customer ordering frequency.

**Analytical Requirements:**

- Validate the `orders` table by comparing `COUNT(*)` with `COUNT(DISTINCT order_id)`. Both must be equal.
- Record the number of distinct customers using `COUNT(DISTINCT user_id)`.
- Count the number of orders per customer.
- Display the 10 customers with the most orders.
- Use the per-customer query as a subquery to calculate:
  - `total_orders`
  - `number_of_customers`
- Sort the frequency distribution by `total_orders`.
- Verify that the sum of customers across all frequency groups equals the distinct customer count.
- Interpret the results in three sentences:
  1. What is the most common order frequency?
  2. How do customer ordering frequencies differ?
  3. What is one limitation of the analysis?

**Deliverable:** `11_customer_order_frequency.sql` with the results summarized in a comment.

**Dataset Scope:** The `orders` table, containing prior, train, and test order records.

**Status:** Completed

### Assignment 12 — Customer Ordering Patterns

**Business Question:**

How does ordering behavior vary among customers?

**Business Purpose:**

Explore differences in how often customers come back, to describe shopping activity and engagement.

**Analytical Requirements:**

- Count the rows where `days_since_prior_order` is `NULL`.
- Compare the NULL count with the number of customers and explain the result in a comment.
- Calculate the following across all orders:
  - Minimum days since prior order.
  - Maximum days since prior order.
  - Average days since prior order.
- For each customer, calculate:
  - `total_orders`
  - `avg_days_between_orders`
- Use the customer-level query as a subquery.
- Round `avg_days_between_orders` to a whole day.
- Group customers by the rounded average ordering interval.
- Calculate:
  - `number_of_customers`
  - Average `total_orders` for each group.
- Interpret the results in three sentences:
  1. What is the typical gap between orders?
  2. How does order count differ between customers with short and long ordering intervals?
  3. What is one limitation of the analysis?

**Deliverable:** `12_customer_ordering_patterns.sql` with the results summarized in a comment.

**Dataset Scope:** The `orders` table.

**Additional Consideration:** Check the largest `days_since_prior_order` value and consider what it means for the averages.

**Status:** Completed

### Assignment 13 — Reordering Behavior

**Business Question:**

Which products are frequently purchased again by customers?

**Business Purpose:**

Identify products that may have strong repeat-purchase demand.

**Analytical Requirements:**

- Validate the row count of `order_products_train` before and after joining it to `products`. Both must be 1,384,617.
- Check that the `reordered` column only contains 0 and 1.
- For each product, calculate:
  - `total_purchases`
  - `total_reorders`
  - `reorder_rate_pct`, rounded to one decimal place.
- Display the top 10 products by `total_reorders`.
- Display the top 10 products by `reorder_rate_pct`.
- Use `HAVING` to retain products with at least 100 purchases for the reorder-rate ranking.
- Interpret the results in three sentences:
  1. Which products are reordered most frequently?
  2. How do the two rankings differ?
  3. What is one limitation of the analysis?

**Deliverable:** `13_reordering_behavior.sql` with the results summarized in a comment.

**Dataset Scope:** `order_products_train` only.

**Status:** Completed

---

## Phase 5 — Business Insights & Recommendations

**Objective:** Translate analytical results into useful business findings.

### Assignment 14 — Identify Business Opportunities

**Business Question:**

Based on the previous analysis, what opportunities can the retailer identify to improve its operations?

**Business Purpose:**

Connect product demand, ordering patterns, and customer behavior to potential operational improvements.

**Status:** Completed

### Assignment 15 — Final Business Recommendations

**Business Question:**

What recommendations can be made to the business based on the findings?

**Business Purpose:**

Present evidence-based recommendations supported by the SQL analysis.

**Status:** Completed (combined with Assignment 14)

---

## Phase 6 — Documentation & GitHub Publication

**Objective:** Prepare the project for professional portfolio presentation.

### Assignment 16 — SQL Documentation

**Requirements:**

- Organize SQL scripts by analytical phase.
- Use clear filenames and comments.
- Ensure queries are readable and reproducible.

**Status:** Completed

### Assignment 17 — Business Findings

**Requirements:**

- Document the business questions.
- Present important findings.
- Explain the implications of the results.
- Include relevant limitations.

**Status:** Completed

### Assignment 18 — GitHub Publication

**Requirements:**

- Prepare a professional README.
- Upload SQL scripts and documentation.
- Provide dataset source attribution.
- Disclose AI assistance transparently.

**Status:** Completed

---

## 3. Dataset Scope & Analytical Considerations

This project uses five tables:

| Table                  | Analytical Use                                 |
| ---------------------- | ---------------------------------------------- |
| `orders`               | Ordering patterns and customer behavior        |
| `order_products_train` | Product purchasing and reorder analysis        |
| `products`             | Product information and category relationships |
| `aisles`               | Grocery aisle analysis                         |
| `departments`          | Department analysis                            |

### Important Dataset Limitation

Product purchasing and reorder findings are based on `order_products_train`, not the complete purchasing history.

Customer ordering analysis uses the `orders` table, which contains prior, train, and test order records.

These differences in dataset scope must be considered when interpreting and communicating the results.

---

## 4. Expected Project Outcome

By completing this project, the author aims to demonstrate the ability to:

- Navigate a relational database.
- Understand relationships between tables.
- Translate business questions into SQL queries.
- Perform exploratory data analysis.
- Validate data and analytical results.
- Interpret SQL query outputs.
- Communicate findings in business language.
- Develop evidence-based business recommendations.
- Present a structured SQL analysis project through GitHub.

**Final Deliverable:** A documented SQL analysis project demonstrating practical SQL skills, analytical thinking, and the ability to translate data into business insights.
