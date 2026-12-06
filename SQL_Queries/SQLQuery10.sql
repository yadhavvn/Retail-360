CREATE VIEW dbo.vw_Country_Sales AS
SELECT
    Country,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail_Analytics
WHERE Is_Valid_Sale = 1
GROUP BY Country;


CREATE VIEW dbo.vw_Product_Sales AS
SELECT
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail_Analytics
WHERE Is_Valid_Sale = 1
  AND StockCode NOT IN ('M', 'DOT', 'POST')
  AND Description NOT LIKE '%POSTAGE%'
GROUP BY StockCode, Description;


CREATE VIEW dbo.vw_Customer_Sales AS
SELECT
    Customer_ID,
    Country,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail_Analytics
WHERE Is_Valid_Sale = 1
  AND Customer_ID IS NOT NULL
GROUP BY Customer_ID, Country;


CREATE VIEW dbo.vw_Customer_Segments AS
WITH Customer_Summary AS
(
    SELECT
        Customer_ID,
        COUNT(DISTINCT Invoice) AS Total_Orders,
        SUM(Sales_Revenue) AS Total_Revenue
    FROM dbo.Retail_Analytics
    WHERE Is_Valid_Sale = 1
      AND Customer_ID IS NOT NULL
    GROUP BY Customer_ID
)
SELECT
    Customer_ID,
    Total_Orders,
    Total_Revenue,
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Customer'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional Customer'
        WHEN Total_Orders BETWEEN 6 AND 20 THEN 'Regular Customer'
        ELSE 'Frequent Customer'
    END AS Customer_Segment
FROM Customer_Summary;


SELECT TOP 10 * FROM dbo.vw_Country_Sales;
SELECT TOP 10 * FROM dbo.vw_Product_Sales;
SELECT TOP 10 * FROM dbo.vw_Customer_Sales;
SELECT TOP 10 * FROM dbo.vw_Customer_Segments;


SELECT 'Monthly Sales' AS View_Name, COUNT(*) AS Total_Rows
FROM dbo.vw_Monthly_Sales

UNION ALL

SELECT 'Country Sales', COUNT(*)
FROM dbo.vw_Country_Sales

UNION ALL

SELECT 'Product Sales', COUNT(*)
FROM dbo.vw_Product_Sales

UNION ALL

SELECT 'Customer Sales', COUNT(*)
FROM dbo.vw_Customer_Sales

UNION ALL

SELECT 'Customer Segments', COUNT(*)
FROM dbo.vw_Customer_Segments;
