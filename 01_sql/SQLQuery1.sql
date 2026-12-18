CREATE DATABASE EcommerceCostumerAnalytics;
use EcommerceCostumerAnalytics;
select count(*) as rows_2009_2010 FROM dbo.[2009-2010];
select count(*) as rows_2009_2010 FROM dbo.[2010-2011];
select Invoice,StockCode,Description, Quantity,
coalesce(
try_convert(datetime2,InvoiceDate,120),
try_convert(datetime2,InvoiceDate,105)
)AS InvoiceDate,
try_convert(decimal(10,2),Price) AS Price,
Customer_ID,Country, '2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[2009-2010]
UNION ALL
select Invoice,StockCode,Description, Quantity,
coalesce(
try_convert(datetime2,InvoiceDate,120),
try_convert(datetime2,InvoiceDate,105)
)AS InvoiceDate,
try_convert(decimal(10,2),Price) AS Price,
Customer_ID,Country, '2010-2011' AS SourceSheet
FROM dbo.[2010-2011];
SELECT COUNT(*) AS Total_Rows from dbo.RetailCombined;
SELECT COUNT(*) AS Failed_Dates FROM dbo.RetailCombined Where InvoiceDate IS NULL;
SELECT COUNT(*) AS Failed_Prices FROM dbo.RetailCombined Where Price IS NULL;
-- check 1 - missing customer id
SELECT COUNT(*) AS Missing_CUstomerID
FROM dbo.RetailCombined where Customer_ID IS NULL;
-- check 2 negative or zero quantity 
SELECT COUNT(*) AS Negative_qty
FROM dbo.RetailCombined Where Quantity<=0;
-- check 3 MISSING DESCRIPTION
SELECT COUNT(*) AS Missing_Description
FROM dbo.RetailCombined Where Description IS NULL;
-- check 4 exact duplicates rows
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
       COUNT(*) AS ExactDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
HAVING COUNT(*) > 1;
--deduplicate and produce the final cleaned table
WITH Deduped AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
            ORDER BY (SELECT NULL)
        ) AS RowNum
    FROM dbo.RetailCombined
)
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
INTO dbo.RetailCleaned
FROM Deduped
WHERE RowNum = 1;
SELECT*FROM dbo.RetailCleaned
