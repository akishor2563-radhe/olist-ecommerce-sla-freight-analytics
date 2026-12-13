USE OlistAnalyticsDB;
GO

BULK INSERT stg.orders
FROM "C:\Users\DELL\Downloads\clean_olist_orders.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT stg.order_items
FROM "C:\Users\DELL\Downloads\clean_olist_items.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT stg.products
FROM "C:\Users\DELL\Downloads\clean_olist_products.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

BULK INSERT stg.payments
FROM "C:\Users\DELL\Downloads\clean_olist_payments.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Row count verify karein
SELECT 'stg.orders' AS table_name, COUNT(*) AS total_rows FROM stg.orders
UNION ALL SELECT 'stg.order_items', COUNT(*) FROM stg.order_items
UNION ALL SELECT 'stg.products', COUNT(*) FROM stg.products
UNION ALL SELECT 'stg.payments', COUNT(*) FROM stg.payments;
