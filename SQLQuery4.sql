USE OlistAnalyticsDB;
GO

TRUNCATE TABLE stg.reviews;
GO

BULK INSERT stg.reviews
FROM "C:\Users\DELL\Downloads\clean_olist_reviews_pipe.csv"
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = '|',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO

SELECT COUNT(*) AS total_review_rows FROM stg.reviews;
GO
