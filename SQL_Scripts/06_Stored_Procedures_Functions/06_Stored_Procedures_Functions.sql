USE Banking_Enterprise_DB;
GO

-- 1. Customer transaction procedure
CREATE OR ALTER PROCEDURE Analytics.usp_GetCustomerTransactions
    @Customer_ID BIGINT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        C.Customer_ID,
        C.First_Name,
        C.Last_Name,
        T.*
    FROM Customer.Customers C
    INNER JOIN Banking.Accounts A
        ON C.Customer_ID = A.Customer_ID
    INNER JOIN Banking.Transactions T
        ON A.Account_ID = T.Account_ID
    WHERE C.Customer_ID = @Customer_ID
      AND T.Transaction_Status = 'Successful';
END;
GO

-- 2. Scalar function: Account transaction total
CREATE OR ALTER FUNCTION Analytics.fn_GetAccountTransactionTotal
(
    @Account_ID BIGINT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @Total DECIMAL(18,2);

    SELECT @Total = COALESCE(SUM(Transaction_Amount), 0)
    FROM Banking.Transactions
    WHERE Account_ID = @Account_ID
      AND Transaction_Status = 'Successful';

    RETURN @Total;
END;
GO

-- 3. Inline table-valued function
CREATE OR ALTER FUNCTION Analytics.fn_GetCustomerTransactionHistory
(
    @Customer_ID BIGINT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        C.Customer_ID,
        C.First_Name,
        C.Last_Name,
        T.Transaction_ID,
        T.Transaction_Reference,
        T.Transaction_Amount,
        T.Transaction_Status
    FROM Customer.Customers C
    INNER JOIN Banking.Accounts A
        ON C.Customer_ID = A.Customer_ID
    INNER JOIN Banking.Transactions T
        ON A.Account_ID = T.Account_ID
    WHERE C.Customer_ID = @Customer_ID
);
GO