# Instacart Market Basket Analysis

**SQL-Based Exploratory Data Analysis of Grocery Purchasing Behavior**

## 1. Project Overview

This project explores customer purchasing patterns, product demand, and shopping behavior using the Instacart Market Basket Analysis dataset.

Taking the role of a Junior Data Analyst at an online grocery retailer, the objective is to investigate purchasing activity, understand customer ordering patterns, and identify potential opportunities for operational improvements.

Using Microsoft SQL Server, this project applies SQL queries to answer business questions and translate analytical results into meaningful business insights and recommendations.

**Project Type:** Exploratory Data Analysis
**Role:** Junior Data Analyst
**Database:** Microsoft SQL Server
**Primary Language:** SQL

## 2. Business Objectives

The project aims to:

- Understand overall customer ordering patterns.
- Identify products and categories with high purchasing activity.
- Explore customer shopping and reordering behavior.
- Compare product demand across departments and aisles.
- Identify potential opportunities for inventory planning and operational improvements.
- Translate analytical findings into actionable business recommendations.

## 3. Dataset Overview

**Dataset:** Instacart Online Grocery Basket Analysis Dataset

**Source:** [Kaggle - Instacart Online Grocery Basket Analysis Dataset](https://www.kaggle.com/datasets/yasserh/instacart-online-grocery-basket-analysis-dataset)

The dataset contains anonymized grocery shopping information, including customer orders, products, grocery departments, aisles, and product reorder indicators.

### Tables Used

| Table                | Description                                                                                         |
| -------------------- | --------------------------------------------------------------------------------------------------- |
| orders               | Customer order information, including user IDs, order sequence, day, hour, and time between orders. |
| order_products_train | Products included in each order in the training dataset.                                            |
| products             | Product information and category relationships.                                                     |
| aisles               | Grocery aisle reference data.                                                                       |
| departments          | Grocery department reference data.                                                                  |

### Dataset Scope & Limitations

This project uses the `order_products_train` table for product purchasing and reorder analysis.

The larger `order_products_prior` dataset is not included in the current analysis. Therefore, findings related to product purchases and reordering represent the training dataset rather than customers' complete purchasing histories.

The `orders` table contains order records from the prior, train, and test datasets, allowing customer ordering patterns to be explored across all available order records.

## 4. Tools & Technologies

- **Microsoft SQL Server 2022 Developer Edition** – Database management and SQL analysis.
- **Visual Studio Code** – SQL script development and organization.
- **Docker** – Running the SQL Server environment.
- **Git & GitHub** – Version control and project documentation.

## 5. Analytical Process & Business Questions

The project is organized into six analytical phases.

### Phase 1 — Data Preparation & Validation

**Objective:** Prepare the database and verify that the imported data is suitable for analysis.

- Create the project database and required tables.
- Define primary keys and foreign keys.
- Import CSV datasets.
- Verify table row counts.
- Check missing values in relevant columns.
- Validate relationships between transaction and product records.
- Identify unmatched records.

### Phase 2 — Exploratory Data Analysis

**Objective:** Understand general ordering patterns and identify departments and aisles with high product availability and purchasing activity.

| Analysis                             | Business Question                                      |
| -------------------------------------- | ------------------------------------------------------ |
| 03. Orders by Day                      | Which day has the highest number of orders?            |
| 04. Orders by Hour                     | During which hours do customers place the most orders? |
| 05. Product Distribution by Department | Which product department has the most products?        |
| 06. Purchasing Activity by Department  | Which department has the most products purchased?      |
| 07. Purchasing Activity by Aisle       | Which aisle generates the most product purchases?      |

### Phase 3 — Product & Category Analysis

**Objective:** Identify products and categories that contribute significantly to purchasing activity.

| Analysis                            | Business Question                                                                                                 |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| 08. Top 10 Most Purchased Products    | Which 10 individual products have the highest purchasing activity?                                                |
| 09. Product Demand Across Departments | Which departments sell a lot from a small range of products, and which sell little from a wide range of products? |
| 10. Product Demand Across Aisles      | How does purchasing activity vary across individual grocery aisles?                                               |

### Phase 4 — Customer Shopping Behavior

**Objective:** Explore customer ordering patterns and understand how customers interact with the retailer.

| Analysis                     | Business Question                                           |
| ------------------------------ | ----------------------------------------------------------- |
| 11. Customer Order Frequency   | How many orders does each customer place?                   |
| 12. Customer Ordering Patterns | How does ordering behavior vary among customers?            |
| 13. Reordering Behavior        | Which products are frequently purchased again by customers? |

### Phase 5 — Business Insights & Recommendations

**Objective:** Translate analytical results into useful business findings.

| Analysis                          | Business Question                                                                                       |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------- |
| 14. Identify Business Opportunities | Based on the previous analysis, what opportunities can the retailer identify to improve its operations? |
| 15. Final Business Recommendations  | What recommendations can be made to the business based on the findings?                                 |

Analyses 14 and 15 are combined into the final business insights and recommendations.

### Phase 6 — Documentation & GitHub Publication

**Objective:** Prepare the project for professional portfolio presentation.

- Organize SQL scripts by analytical phase.
- Document business questions and analytical findings.
- Explain business implications and relevant limitations.
- Prepare a professional README.
- Provide dataset source attribution.
- Disclose AI assistance transparently.

## 6. Key Business Findings

Product findings come from `order_products_train`. Customer ordering findings come from the full `orders` table.

| Area | Finding |
| --- | --- |
| Department demand | Produce has the highest total purchases (409,087) and the highest purchases per product (266.9), without having the widest product range. |
| Top product | Banana leads in total purchases (18,726) and total reorders (16,557). It accounts for 4.6% of all produce purchases. |
| Reordering | Organic low fat milk has the highest reorder rate (91.3%) but only 368 total purchases. Six of the top 10 products by reorder rate are labeled "Organic". |
| Assortment | Snacks has the most products sold (5,020) but only 23.7 purchases per product. Beverages has fewer products (3,526) and 32.3 purchases per product. |
| Customer behavior | The most common average gap between orders is 14 days (10,172 customers). Customers who shop more often place the most orders, from about 59 orders at a 3-day gap to about 7.6 at a 22-day gap. |

Full findings, caveats and recommendations: [`docs/business_findings.md`](docs/business_findings.md).

## 7. Business Opportunities & Recommendations

Recommendations are based on the SQL findings above and separate observed patterns from suggested business actions.

1. **Protect availability of high-demand produce**, starting with products like Banana. *Caveat:* the dataset has no stock data, so it cannot show whether stockouts actually happen.
2. **Test an "Organic" section** to promote high-reorder products. *Caveat:* a high reorder rate on a small number of purchases is a weaker signal than a high rate on a large volume.
3. **Review the snacks assortment** as a before-and-after test. *Caveat:* removing products may also remove their sales, so a higher purchases-per-product rate is not guaranteed.

## 8. Repository Structure

```
sql_script/   SQL scripts 00-13, one per analysis
docs/         Business questions, findings, AI disclosure, master document
dataset/      Dataset source and scope notes
reports/      Result screenshots (PDF)
```

## 9. Analytical Limitations

The project has several limitations:

- Product purchasing and reorder analysis uses `order_products_train` rather than the complete purchasing history.
- Customer information is anonymized, limiting the ability to investigate individual customer characteristics.
- The dataset represents historical purchasing records rather than real-time transactions.
- The analysis identifies patterns and associations but does not establish causal relationships.
- Reorder frequency alone does not necessarily indicate customer satisfaction or product preference.
- `days_since_prior_order` is capped at 30, so the 30-day group means "30 days or more".

## 10. AI Assistance Disclosure

AI tools were used as study assistants and project mentors throughout this project.

### ChatGPT (OpenAI)

ChatGPT supported the project from Phase 1, including:

- Guiding the initial database setup.
- Assisting with database and table creation.
- Explaining primary keys and foreign key relationships.
- Providing guidance during CSV imports and troubleshooting.
- Explaining SQL concepts and relational database structures.
- Providing hints, feedback, and reviews of SQL queries.
- Helping formulate business questions and structure the analytical workflow.

### Claude (Anthropic)

Claude joined as a study assistant and project mentor from Analysis 08 onward.

Its contributions included:

- Explaining new SQL concepts before their application in analyses.
- Writing and revising analysis briefs and the project plan.
- Providing hints and reviewing SQL queries without writing the analytical queries.
- Independently checking query results against the source CSV files.
- Supporting the preparation of project documentation and portfolio materials.
- Reorganizing the repository, updating the README, and committing and pushing those changes to GitHub at the author's request. The author reviewed the result.

### Independent Work

The author independently writes and executes analytical SQL queries, evaluates query results, and develops business interpretations and recommendations.

AI tools are used as learning and development resources rather than replacements for the author's analytical work.

Further details are available in [`docs/ai_assistance.md`](docs/ai_assistance.md).

---

**Author:** Fajri Arbiantoro
**Project:** Instacart Market Basket Analysis
**Primary Language:** SQL
**Database Environment:** Microsoft SQL Server 2022
