USE Banking_Enterprise_DB;
GO

-- 1. Create an index on Account_ID
CREATE NONCLUSTERED INDEX IX_Transactions_Account_ID
ON Banking.Transactions(Account_ID);
GO

-- 2. Create a composite index
CREATE NONCLUSTERED INDEX IX_Transactions_Account_Date
ON Banking.Transactions(Account_ID, Transaction_Date);
GO

-- 3. Test account-based filtering
SELECT *
FROM Banking.Transactions
WHERE Account_ID = 1;

-- 4. Test account and date filtering
SELECT *
FROM Banking.Transactions
WHERE Account_ID = 1
  AND Transaction_Date >= '2024-06-01'
  AND Transaction_Date < '2024-07-01';

-- 5. Measure query performance
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT *
FROM Banking.Transactions
WHERE Account_ID = 1;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO