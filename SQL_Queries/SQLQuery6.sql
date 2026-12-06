SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;

SELECT TOP 15
    Country,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
GROUP BY Country
ORDER BY Total_Revenue DESC;

SELECT TOP 15
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
GROUP BY
    StockCode,
    Description
ORDER BY Total_Revenue DESC;

SELECT TOP 15
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
  AND StockCode NOT IN ('M', 'DOT', 'POST')
  AND Description NOT LIKE '%POSTAGE%'
GROUP BY
    StockCode,
    Description
ORDER BY Total_Revenue DESC;

SELECT TOP 15
    Customer_ID,
    Country,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
  AND Customer_ID IS NOT NULL
GROUP BY
    Customer_ID,
    Country
ORDER BY Total_Revenue DESC;



WITH Customer_Summary AS
(
    SELECT
        Customer_ID,
        COUNT(DISTINCT Invoice) AS Total_Orders,
        SUM(Sales_Revenue) AS Total_Revenue
    FROM dbo.Retail
    WHERE Is_Valid_Sale = 1
      AND Customer_ID IS NOT NULL
    GROUP BY Customer_ID
)
SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Customer'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional Customer'
        WHEN Total_Orders BETWEEN 6 AND 20 THEN 'Regular Customer'
        ELSE 'Frequent Customer'
    END AS Customer_Segment,
    COUNT(*) AS Number_of_Customers,
    SUM(Total_Revenue) AS Segment_Revenue,
    AVG(Total_Revenue) AS Average_Customer_Revenue
FROM Customer_Summary
GROUP BY
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Customer'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional Customer'
        WHEN Total_Orders BETWEEN 6 AND 20 THEN 'Regular Customer'
        ELSE 'Frequent Customer'
    END
ORDER BY Segment_Revenue DESC;
