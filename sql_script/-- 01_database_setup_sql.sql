-- 01_database_setup_sql

USE Instacart_Analysis;
GO

CREATE TABLE aisles (
    aisle_id INT PRIMARY KEY,
    aisle VARCHAR(100)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(500),
    aisle_id INT,
    department_id INT,

    FOREIGN KEY (aisle_id) REFERENCES aisles(aisle_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    eval_set VARCHAR(20),
    order_number INT,
    order_dow INT,
    order_hour_of_day INT,
    days_since_prior_order FLOAT
);

CREATE TABLE order_products_train (
    order_id INT,
    product_id INT,
    add_to_cart_order INT,
    reordered INT,

    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
GO

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

USE Instacart_Analysis;
GO

BULK INSERT aisles
FROM '/var/opt/mssql/instacart/aisles.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

BULK INSERT departments
FROM '/var/opt/mssql/instacart/departments.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS total_aisles
FROM aisles;

SELECT COUNT(*) AS total_departments
FROM departments;

USE Instacart_Analysis;
GO

BULK INSERT products
FROM '/var/opt/mssql/instacart/products.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS imported_products
FROM products;

USE Instacart_Analysis;
GO

BULK INSERT products
FROM '/var/opt/mssql/instacart/products.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS total_products
FROM products;

SELECT *
FROM products
WHERE product_id = 75;

USE Instacart_Analysis;
GO

BULK INSERT orders
FROM '/var/opt/mssql/instacart/orders.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT TOP 10 *
FROM orders;

USE Instacart_Analysis;
GO

BULK INSERT order_products_train
FROM '/var/opt/mssql/instacart/order_products__train.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
GO

SELECT COUNT(*) AS total_order_products
FROM order_products_train;

