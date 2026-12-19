USE Banking_Enterprise_DB;
GO

-- 1. Find customers with missing emails
SELECT *
FROM Customer.Customers
WHERE Email IS NULL OR TRIM(Email) = '';

-- 2. Find customers with invalid email format
SELECT *
FROM Customer.Customers
WHERE Email IS NOT NULL
  AND Email NOT LIKE '%_@_%._%';

-- 3. Find duplicate customer emails
SELECT Email, COUNT(*) AS Total_Count
FROM Customer.Customers
WHERE Email IS NOT NULL
GROUP BY Email
HAVING COUNT(*) > 1;

-- 4. Find invalid transaction amounts
SELECT *
FROM Banking.Transactions
WHERE Transaction_Amount <= 0;

-- 5. Find transactions with missing descriptions
SELECT *
FROM Banking.Transactions
WHERE Description IS NULL OR TRIM(Description) = '';

-- 6. Find accounts with negative balances
SELECT *
FROM Banking.Accounts
WHERE Account_Balance < 0;

-- 7. View data quality issues
SELECT *
FROM Audit.Data_Quality_Log
ORDER BY Detected_Date DESC;
GO