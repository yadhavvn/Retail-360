SELECT
    S.Invoice AS Original_Invoice,
    C.Invoice AS Cancellation_Invoice,
    S.Customer_ID,
    S.StockCode,
    S.Description,
    S.Quantity AS Original_Quantity,
    C.Quantity AS Cancelled_Quantity,
    S.Price,
    S.InvoiceDate AS Original_Date,
    C.InvoiceDate AS Cancellation_Date,
    S.Sales_Revenue AS Revenue_To_Review
FROM dbo.Retail S
INNER JOIN dbo.Retail C
    ON S.Customer_ID = C.Customer_ID
    AND S.StockCode = C.StockCode
    AND S.Quantity = -C.Quantity
    AND ABS(S.Price - C.Price) < 0.0001
WHERE S.Is_Cancelled = 0
    AND C.Is_Cancelled = 1
    AND S.Is_Valid_Sale = 1
    AND C.InvoiceDate >= S.InvoiceDate
    AND C.InvoiceDate < DATEADD(DAY, 1, S.InvoiceDate)
ORDER BY S.InvoiceDate;


SELECT
    S.Invoice AS Original_Invoice,
    S.Customer_ID,
    S.StockCode,
    S.Quantity AS Original_Quantity,
    COUNT(DISTINCT C.Invoice) AS Matching_Cancellations
FROM dbo.Retail S
INNER JOIN dbo.Retail C
    ON S.Customer_ID = C.Customer_ID
    AND S.StockCode = C.StockCode
    AND S.Quantity = -C.Quantity
    AND ABS(S.Price - C.Price) < 0.0001
WHERE S.Is_Cancelled = 0
    AND C.Is_Cancelled = 1
    AND S.Is_Valid_Sale = 1
    AND C.InvoiceDate >= S.InvoiceDate
    AND C.InvoiceDate < DATEADD(DAY, 1, S.InvoiceDate)
GROUP BY
    S.Invoice,
    S.Customer_ID,
    S.StockCode,
    S.Quantity
HAVING COUNT(DISTINCT C.Invoice) > 1
ORDER BY Matching_Cancellations DESC;

SELECT
    Invoice,
    InvoiceDate,
    Customer_ID,
    StockCode,
    Description,
    Quantity,
    Price,
    Is_Cancelled,
    Is_Return,
    Sales_Revenue
FROM dbo.Retail
WHERE Customer_ID = 12931
  AND StockCode = '20975'
ORDER BY InvoiceDate, Invoice;

SELECT
    Invoice,
    InvoiceDate,
    Customer_ID,
    StockCode,
    Description,
    Quantity,
    Price,
    Sales_Revenue
FROM dbo.Retail
WHERE Invoice IN ('508095', '508096', 'C508132', 'C508134', 'C508140')
ORDER BY Invoice, StockCode;
