SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    CAST(Price AS DECIMAL(10,4)) AS Price,
    CAST(Customer_ID AS BIGINT) AS Customer_ID,
    Country,
    Is_Cancelled,
    Is_Return,
    Invalid_price,
    Missing_Customer,
    CAST(Revenue AS DECIMAL(18,4)) AS Revenue,
    Is_Valid_Sale,
    CAST(Sales_Revenue AS DECIMAL(18,4)) AS Sales_Revenue
INTO dbo.Retail_Analytics
FROM dbo.Retail;



SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Customer_ID) AS Identified_Customers,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Customers
FROM dbo.Retail_Analytics;


SELECT
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Retail_Analytics'
ORDER BY ORDINAL_POSITION;
