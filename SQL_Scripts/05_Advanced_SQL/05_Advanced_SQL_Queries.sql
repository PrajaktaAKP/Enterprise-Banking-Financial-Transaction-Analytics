USE Banking_Enterprise_DB;
GO

-- 1. INNER JOIN: Customers and Accounts
SELECT C.Customer_ID, C.First_Name, A.Account_Number
FROM Customer.Customers C
INNER JOIN Banking.Accounts A
    ON C.Customer_ID = A.Customer_ID;

-- 2. LEFT JOIN: Accounts and Transactions
SELECT A.Account_Number, T.Transaction_Reference
FROM Banking.Accounts A
LEFT JOIN Banking.Transactions T
    ON A.Account_ID = T.Account_ID;

-- 3. Subquery: Transactions above average amount
SELECT *
FROM Banking.Transactions
WHERE Transaction_Amount >
    (SELECT AVG(Transaction_Amount)
     FROM Banking.Transactions);

-- 4. CTE: Rank transactions by amount
WITH RankedTransactions AS
(
    SELECT *,
        ROW_NUMBER() OVER
        (ORDER BY Transaction_Amount DESC) AS Row_Num
    FROM Banking.Transactions
)
SELECT *
FROM RankedTransactions
WHERE Row_Num <= 5;

-- 5. Window function: Running transaction total
SELECT
    Account_ID,
    Transaction_Date,
    Transaction_Amount,
    SUM(Transaction_Amount) OVER
    (
        PARTITION BY Account_ID
        ORDER BY Transaction_Date
    ) AS Running_Total
FROM Banking.Transactions;

-- 6. CASE: Classify transaction risk
SELECT
    Transaction_ID,
    Transaction_Amount,
    CASE
        WHEN Transaction_Amount >= 50000 THEN 'High Risk'
        WHEN Transaction_Amount >= 20000 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS Risk_Level
FROM Banking.Transactions;

-- 7. HAVING: Customers with multiple accounts
SELECT Customer_ID, COUNT(*) AS Total_Accounts
FROM Banking.Accounts
GROUP BY Customer_ID
HAVING COUNT(*) > 1;
GO