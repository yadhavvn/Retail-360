WITH Order_Summary AS
(
    SELECT
        Invoice,
        Country,
        SUM(Sales_Revenue) AS Order_Revenue
    FROM dbo.Retail
    WHERE Is_Valid_Sale = 1
    GROUP BY Invoice, Country
)
SELECT
    Country,
    COUNT(*) AS Total_Orders,
    SUM(Order_Revenue) AS Total_Revenue,
    AVG(Order_Revenue) AS Average_Order_Value
FROM Order_Summary
GROUP BY Country
HAVING COUNT(*) >= 10
ORDER BY Average_Order_Value DESC;


SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Sales_Revenue) AS Total_Revenue,
    SUM(Sales_Revenue) /
        NULLIF(COUNT(DISTINCT Invoice), 0) AS Average_Order_Value
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
GROUP BY YEAR(InvoiceDate)
ORDER BY Sales_Year;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Retail'
ORDER BY ORDINAL_POSITION;


SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Customer_ID) AS Non_Null_Customer_IDs,
    SUM(CASE
        WHEN Customer_ID <> FLOOR(Customer_ID) THEN 1
        ELSE 0
    END) AS Non_Integer_IDs,
    MIN(Customer_ID) AS Minimum_ID,
    MAX(Customer_ID) AS Maximum_ID
FROM dbo.Retail;

SELECT
    SUM(CASE WHEN TRY_CONVERT(DECIMAL(10,4), Price) IS NULL
             AND Price IS NOT NULL THEN 1 ELSE 0 END) AS Invalid_Prices,

    SUM(CASE WHEN TRY_CONVERT(DECIMAL(18,4), Revenue) IS NULL
             AND Revenue IS NOT NULL THEN 1 ELSE 0 END) AS Invalid_Revenue,

    SUM(CASE WHEN TRY_CONVERT(DECIMAL(18,4), Sales_Revenue) IS NULL
             AND Sales_Revenue IS NOT NULL THEN 1 ELSE 0 END) AS Invalid_Sales_Revenue
FROM dbo.Retail;
