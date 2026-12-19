USE Banking_Enterprise_DB;
GO

-- 1. Display all customers
SELECT * FROM Customer.Customers;

-- 2. Display active customers
SELECT *
FROM Customer.Customers
WHERE Customer_Status = 'Active';

-- 3. Find customers registered after January 2024
SELECT *
FROM Customer.Customers
WHERE Registration_Date >= '2024-02-01';

-- 4. Count total customers
SELECT COUNT(*) AS Total_Customers
FROM Customer.Customers;

-- 5. Count customers by type
SELECT Customer_Type, COUNT(*) AS Total_Customers
FROM Customer.Customers
GROUP BY Customer_Type;

-- 6. Find accounts with balance greater than 50000
SELECT *
FROM Banking.Accounts
WHERE Account_Balance > 50000;

-- 7. Find successful transactions
SELECT *
FROM Banking.Transactions
WHERE Transaction_Status = 'Successful';

-- 8. Display the five largest transactions
SELECT TOP 5 *
FROM Banking.Transactions
ORDER BY Transaction_Amount DESC;

-- 9. Calculate total successful transaction value
SELECT SUM(Transaction_Amount) AS Total_Successful_Amount
FROM Banking.Transactions
WHERE Transaction_Status = 'Successful';

-- 10. Count transactions by status
SELECT Transaction_Status, COUNT(*) AS Total_Transactions
FROM Banking.Transactions
GROUP BY Transaction_Status;
GO