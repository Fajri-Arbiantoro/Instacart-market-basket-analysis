# Dataset Source & Documentation

## 1. Dataset Source

**Dataset:** Instacart Online Grocery Basket Analysis

**Source:** [Kaggle – Instacart Online Grocery Basket Analysis Dataset](https://www.kaggle.com/datasets/yasserh/instacart-online-grocery-basket-analysis-dataset)

**Description:**

This project uses the Instacart grocery purchasing dataset, which contains anonymized customer order information and product-level purchasing records.

The dataset was downloaded from Kaggle and imported into SQL Server for analysis.

## 2. Tables Used

Five tables were used in this project:

| Table | Description |
|---|---|
| `orders` | Contains customer order information, including order sequence and days since the previous order. |
| `order_products_train` | Contains product-level records for orders in the training dataset, including reorder information. |
| `products` | Contains product names and their associated aisle and department IDs. |
| `aisles` | Contains aisle names. |
| `departments` | Contains department names. |

## 3. Dataset Scope by Analysis

Different analyses use different tables and therefore have different data scopes.

### Customer Analysis

**Main table:** `orders`

Used for:
- Orders by day and hour.
- Customer order frequency.
- Customer ordering patterns.
- Time between customer orders.

The `orders` table contains prior, train, and test order records.

### Product & Reorder Analysis

**Main table:** `order_products_train`

Used for:
- Top 10 most purchased products.
- Product demand by department.
- Product demand by aisle.
- Product reordering behavior.

These analyses use product-level records from the training dataset only. The `order_products_prior` table is not included in this project.

## 4. Important Data Considerations

- Product purchasing and reorder findings represent the training dataset, not customers' complete product purchasing histories.
- Customer ordering analysis uses the broader order records available in the `orders` table.
- Results from customer analysis and product analysis should not be treated as if they represent exactly the same transaction population.
- The product, aisle, and department tables provide descriptive information used to identify and categorize products.

## 5. Database Environment

| Item | Details |
|---|---|
| Database | InstacartAnalysis |
| Database Engine | Microsoft SQL Server 2022 Developer Edition |
| Environment | Docker |
| Query Editor | Visual Studio Code |

## 6. Data Preparation

The downloaded CSV files were imported into SQL Server and organized into relational tables.

Primary and foreign key relationships were established where appropriate to support joins and analysis.

Data validation and exploration were performed before the analytical assignments.