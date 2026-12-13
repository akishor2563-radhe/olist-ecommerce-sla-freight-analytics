IF DB_ID('OlistAnalyticsDB') IS NULL
    CREATE DATABASE OlistAnalyticsDB;
GO

USE OlistAnalyticsDB;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'stg')
    EXEC('CREATE SCHEMA stg');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'prod')
    EXEC('CREATE SCHEMA prod');
GO

DROP TABLE IF EXISTS stg.orders;
CREATE TABLE stg.orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME2,
    order_approved_at DATETIME2,
    order_delivered_carrier_date DATETIME2,
    order_delivered_customer_date DATETIME2,
    order_estimated_delivery_date DATETIME2,
    actual_delivery_days FLOAT,
    delivery_delay_days FLOAT,
    sla_status VARCHAR(30),
    order_year_month VARCHAR(10)
);

DROP TABLE IF EXISTS stg.order_items;
CREATE TABLE stg.order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME2,
    price FLOAT,
    freight_value FLOAT,
    total_item_value FLOAT,
    freight_share_pct FLOAT
);

DROP TABLE IF EXISTS stg.products;
CREATE TABLE stg.products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght FLOAT,
    product_description_lenght FLOAT,
    product_photos_qty FLOAT,
    product_weight_g FLOAT,
    product_length_cm FLOAT,
    product_height_cm FLOAT,
    product_width_cm FLOAT,
    product_category_name_english VARCHAR(100),
    category_clean VARCHAR(100)
);

DROP TABLE IF EXISTS stg.payments;
CREATE TABLE stg.payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value FLOAT
);

DROP TABLE IF EXISTS stg.reviews;
CREATE TABLE stg.reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title NVARCHAR(255),
    review_comment_message NVARCHAR(MAX),
    review_creation_date DATETIME2,
    review_answer_timestamp DATETIME2
);
GO