USE Banking_Enterprise_DB;
GO

-- 1. Monthly successful transaction summary
SELECT
    YEAR(Transaction_Date) AS Transaction_Year,
    MONTH(Transaction_Date) AS Transaction_Month,
    COUNT(*) AS Total_Transactions,
    SUM(Transaction_Amount) AS Total_Amount
FROM Banking.Transactions
WHERE Transaction_Status = 'Successful'
GROUP BY YEAR(Transaction_Date), MONTH(Transaction_Date);

-- 2. Top 5 customers by transaction value
SELECT TOP 5
    C.Customer_ID,
    C.First_Name,
    C.Last_Name,
    SUM(T.Transaction_Amount) AS Total_Transaction_Value
FROM Customer.Customers C
INNER JOIN Banking.Accounts A
    ON C.Customer_ID = A.Customer_ID
INNER JOIN Banking.Transactions T
    ON A.Account_ID = T.Account_ID
WHERE T.Transaction_Status = 'Successful'
GROUP BY C.Customer_ID, C.First_Name, C.Last_Name
ORDER BY Total_Transaction_Value DESC;

-- 3. Accounts with no transactions
SELECT A.*
FROM Banking.Accounts A
LEFT JOIN Banking.Transactions T
    ON A.Account_ID = T.Account_ID
WHERE T.Transaction_ID IS NULL;

-- 4. Customers with multiple accounts
SELECT Customer_ID, COUNT(*) AS Total_Accounts
FROM Banking.Accounts
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

-- 5. Failed transactions by account
SELECT
    Account_ID,
    COUNT(*) AS Failed_Transactions,
    SUM(Transaction_Amount) AS Failed_Amount
FROM Banking.Transactions
WHERE Transaction_Status = 'Failed'
GROUP BY Account_ID;

-- 6. Deposit and withdrawal summary
SELECT
    Account_ID,
    SUM(CASE
        WHEN Transaction_Type = 'Deposit'
        AND Transaction_Status = 'Successful'
        THEN Transaction_Amount ELSE 0 END) AS Total_Deposits,
    SUM(CASE
        WHEN Transaction_Type = 'Withdrawal'
        AND Transaction_Status = 'Successful'
        THEN Transaction_Amount ELSE 0 END) AS Total_Withdrawals
FROM Banking.Transactions
GROUP BY Account_ID;

-- 7. Customer account summary view
SELECT *
FROM Analytics.vw_Customer_Account_Summary;

-- 8. Banking analytics view
SELECT *
FROM Analytics.vw_Banking_Analytics;
GO