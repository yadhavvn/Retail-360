SELECT
    Invoice,
    MIN(InvoiceDate) AS Invoice_Date,
    COUNT(*) AS Product_Lines,
    SUM(Quantity) AS Total_Quantity,
    SUM(Quantity * Price) AS Net_Line_Value,
    SUM(Sales_Revenue) AS Recorded_Sales_Revenue
FROM dbo.Retail
WHERE Invoice IN (
    '508095',
    '508096',
    'C508132',
    'C508134',
    'C508140'
)
GROUP BY Invoice
ORDER BY MIN(InvoiceDate);

SELECT
    S.Invoice AS Original_Invoice,
    C.Invoice AS Cancellation_Invoice,
    COUNT(*) AS Matched_Product_Lines,
    SUM(S.Quantity) AS Original_Quantity,
    SUM(-C.Quantity) AS Cancelled_Quantity,
    SUM(S.Quantity * S.Price) AS Original_Value,
    SUM(-C.Quantity * C.Price) AS Cancellation_Value
FROM dbo.Retail S
INNER JOIN dbo.Retail C
    ON S.Customer_ID = C.Customer_ID
    AND S.StockCode = C.StockCode
    AND S.Quantity = -C.Quantity
    AND ABS(S.Price - C.Price) < 0.0001
WHERE S.Invoice IN ('508095', '508096')
  AND C.Invoice IN ('C508132', 'C508134')
  AND S.Is_Cancelled = 0
  AND C.Is_Cancelled = 1
GROUP BY S.Invoice, C.Invoice
ORDER BY S.Invoice, C.Invoice;

SELECT
    StockCode,
    Description,
    Quantity,
    Price,
    Quantity * Price AS Line_Value
FROM dbo.Retail
WHERE Invoice = 'C508140'
ORDER BY StockCode;

SELECT
    S.Invoice AS Original_Invoice,
    S.StockCode,
    S.Quantity AS Original_Quantity,
    -C.Quantity AS Cancelled_Quantity,
    S.Price AS Original_Price,
    C.Price AS Cancellation_Price
FROM dbo.Retail S
INNER JOIN dbo.Retail C
    ON S.Customer_ID = C.Customer_ID
    AND S.StockCode = C.StockCode
WHERE S.Invoice IN ('508095', '508096')
  AND C.Invoice = 'C508140'
ORDER BY S.Invoice, S.StockCode;
