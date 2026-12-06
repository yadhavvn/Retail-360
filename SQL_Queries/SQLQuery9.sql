CREATE VIEW dbo.vw_Monthly_Sales AS
SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail_Analytics
WHERE Is_Valid_Sale = 1
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate);



SELECT *
FROM dbo.vw_Monthly_Sales
ORDER BY Sales_Year, Sales_Month;
