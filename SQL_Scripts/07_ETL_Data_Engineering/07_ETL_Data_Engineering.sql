USE Banking_Enterprise_DB;
GO

-- 1. Read the last successful load timestamp
DECLARE @Last_Load_DateTime DATETIME2(3);

SELECT @Last_Load_DateTime = Last_Load_DateTime
FROM Staging.Incremental_Load_Control
WHERE Table_Name = 'Customer.Customers'
  AND Last_Load_Status = 'Success';

-- 2. Extract new and modified customer records
SELECT *
FROM Customer.Customers
WHERE COALESCE(Modified_Date, Created_Date) > @Last_Load_DateTime;

-- 3. Identify duplicate customer emails
SELECT Email, COUNT(*) AS Duplicate_Count
FROM Customer.Customers
WHERE Email IS NOT NULL
GROUP BY Email
HAVING COUNT(*) > 1;

-- 4. Start an ETL batch
EXEC Audit.usp_Start_ETL_Batch
    @Pipeline_Name = 'Customer_Incremental_Load';

-- 5. View ETL batch history
SELECT *
FROM Audit.ETL_Batch_Log
ORDER BY Batch_ID DESC;

-- 6. View ETL errors
SELECT *
FROM Audit.ETL_Error_Log
ORDER BY Error_Date DESC;

-- 7. View incremental load control
SELECT *
FROM Staging.Incremental_Load_Control;

-- 8. View staged customer data
SELECT *
FROM Staging.Customer_Incremental_Load;
GO