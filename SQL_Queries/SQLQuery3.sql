SELECT
    Invoice,
    InvoiceDate,
    Customer_ID,
    Country,
    COUNT(*) AS Product_Lines,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Revenue) AS Total_Revenue
FROM dbo.Retail
WHERE Invoice IN (
    '497946',
    '581483',
    '541431',
    '501534'
)
AND Is_Valid_Sale = 1
GROUP BY
    Invoice,
    InvoiceDate,
    Customer_ID,
    Country
ORDER BY Total_Quantity DESC;


SELECT
    Invoice,
    InvoiceDate,
    StockCode,
    Description,
    Quantity,
    Price,
    Sales_Revenue,
    Is_Cancelled,
    Is_Return,
    Is_Valid_Sale
FROM dbo.Retail
WHERE Customer_ID = 12346
ORDER BY InvoiceDate;


SELECT
    Invoice,
    InvoiceDate,
    StockCode,
    Description,
    Quantity,
    Sales_Revenue,
    Is_Cancelled,
    Is_Return
FROM dbo.Retail
WHERE Customer_ID = 13902
ORDER BY InvoiceDate;

SELECT
    Invoice,
    InvoiceDate,
    Customer_ID,
    StockCode,
    Description,
    Quantity,
    Price,
    Is_Cancelled,
    Is_Valid_Sale
FROM dbo.Retail
WHERE Invoice IN ('541431', 'C541433')
ORDER BY InvoiceDate;
