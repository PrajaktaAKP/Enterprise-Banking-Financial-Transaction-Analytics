USE Banking_Enterprise_DB;
GO

-- 1. Customers
CREATE TABLE Customer.Customers
(
    Customer_ID BIGINT IDENTITY(1,1) PRIMARY KEY,
    First_Name NVARCHAR(100) NOT NULL,
    Last_Name NVARCHAR(100) NOT NULL,
    Date_Of_Birth DATE NOT NULL,
    Gender VARCHAR(20),
    Email NVARCHAR(254),
    Phone_Number VARCHAR(20),
    Customer_Type VARCHAR(20) NOT NULL,
    Registration_Date DATE NOT NULL,
    Customer_Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Created_Date DATETIME2(3) NOT NULL DEFAULT SYSUTCDATETIME(),
    Modified_Date DATETIME2(3),
    Effective_Start_Date DATETIME2(3),
    Effective_End_Date DATETIME2(3),
    Is_Current BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_Customers_Gender
        CHECK (Gender IN ('Male', 'Female', 'Other') OR Gender IS NULL),

    CONSTRAINT CK_Customers_Type
        CHECK (Customer_Type IN ('Individual', 'Business')),

    CONSTRAINT CK_Customers_Status
        CHECK (Customer_Status IN ('Active', 'Inactive', 'Blocked')),

    CONSTRAINT CK_Customers_DOB
        CHECK (Date_Of_Birth <= Registration_Date),

    CONSTRAINT UQ_Customers_Email UNIQUE (Email)
);
GO

-- 2. Accounts
CREATE TABLE Banking.Accounts
(
    Account_ID BIGINT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID BIGINT NOT NULL,
    Account_Number VARCHAR(20) NOT NULL UNIQUE,
    Account_Type VARCHAR(30) NOT NULL,
    Account_Open_Date DATE NOT NULL,
    Account_Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Account_Balance DECIMAL(18,2) NOT NULL DEFAULT 0,

    CONSTRAINT FK_Accounts_Customers
        FOREIGN KEY (Customer_ID)
        REFERENCES Customer.Customers(Customer_ID),

    CONSTRAINT CK_Accounts_Type
        CHECK (Account_Type IN
        ('Savings', 'Current', 'Salary', 'Fixed Deposit')),

    CONSTRAINT CK_Accounts_Status
        CHECK (Account_Status IN ('Active', 'Inactive', 'Closed')),

    CONSTRAINT CK_Accounts_Balance
        CHECK (Account_Balance >= 0)
);
GO

-- 3. Transactions
CREATE TABLE Banking.Transactions
(
    Transaction_ID BIGINT IDENTITY(1,1) PRIMARY KEY,
    Account_ID BIGINT NOT NULL,
    Transaction_Reference VARCHAR(50) NOT NULL UNIQUE,
    Transaction_Type VARCHAR(30) NOT NULL,
    Transaction_Amount DECIMAL(18,2) NOT NULL,
    Transaction_Date DATETIME2(3) NOT NULL,
    Transaction_Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    Description NVARCHAR(250),
    Created_Date DATETIME2(3) NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_Transactions_Accounts
        FOREIGN KEY (Account_ID)
        REFERENCES Banking.Accounts(Account_ID),

    CONSTRAINT CK_Transactions_Type
        CHECK (Transaction_Type IN
        ('Deposit', 'Withdrawal', 'Transfer')),

    CONSTRAINT CK_Transactions_Amount
        CHECK (Transaction_Amount > 0),

    CONSTRAINT CK_Transactions_Status
        CHECK (Transaction_Status IN
        ('Successful', 'Pending', 'Failed'))
);
GO