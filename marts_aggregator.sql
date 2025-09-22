--Total sales per product.
--products table

DROP TABLE IF EXISTS products;
CREATE TABLE products AS
SELECT
    "Product",
    SUM("Amount") AS total_sales
FROM stg_sales
GROUP BY "Product";

CREATE INDEX idx_products_product ON products("Product");

--Total sales per customer.
-- customers table
DROP TABLE IF EXISTS customers;
CREATE TABLE customers AS
SELECT
    "CustomerName",
    SUM("Amount") AS total_sales
FROM stg_sales
GROUP BY "CustomerName";

CREATE INDEX idx_customers_customer ON customers("CustomerName");