select count(*) as missing_cust_id from Retail where Customer_ID is null;

select count(*) as missing_desc from Retail where Description is null;

select count(*) as zero_sales_revenue from Retail where Sales_Revenue = 0;

select Is_Cancelled,Is_Return,Invalid_Price,Is_Valid_Sale,count(*) as Record_Count from Retail where Sales_Revenue = 0
group by Is_Cancelled,Is_Return,Invalid_Price,Is_Valid_Sale order by Record_Count

SELECT TOP 10
    Invoice,
    StockCode,
    Description,
    Quantity,
    Price,
    Sales_Revenue,
    Country
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
ORDER BY Sales_Revenue DESC;


SELECT
    Invoice,
    COUNT(*) AS Number_Of_Products,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Invoice_Revenue,
    COUNT(DISTINCT StockCode) AS Unique_Products,
    MAX(Country) AS Country
FROM dbo.Retail
WHERE Is_Valid_Sale = 1
  AND Invoice IN ('581483', '541431', '497946', '501534')
GROUP BY Invoice
ORDER BY Total_Quantity DESC;
select top 20 
    Invoice,
    StockCode,
    Description,
    Quantity,
    Price,
    Sales_Revenue,
    Country
from Retail
where Is_Valid_Sale=1
order by Quantity desc;

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    Price,
    Sales_Revenue
FROM dbo.Retail
WHERE Invoice IN ('581483', '541431')
ORDER BY Invoice, Quantity DESC;

