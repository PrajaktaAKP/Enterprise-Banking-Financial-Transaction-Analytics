USE Banking_Enterprise_DB;
GO

-- Insert Customers
INSERT INTO Customer.Customers
(
    First_Name, Last_Name, Date_Of_Birth, Gender,
    Email, Phone_Number, Customer_Type, Registration_Date
)
VALUES
('Amit', 'Sharma', '1990-05-15', 'Male',
 'amit.updated@email.com', '9999900001', 'Individual', '2024-01-10'),

('Priya', 'Patel', '1995-08-22', 'Female',
 'priya.patel@email.com', '9876543211', 'Individual', '2024-02-15'),

('Rahul', 'Verma', '1988-11-03', 'Male',
 'rahul.verma@email.com', '9876543212', 'Individual', '2024-03-20'),

('Sneha', 'Mehta', '1992-04-18', 'Female',
 'sneha.mehta@email.com', '9876543213', 'Individual', '2024-04-05'),

('ABC Technologies', 'Pvt Ltd', '1985-01-01', NULL,
 'contact@abctech.com', '9876543214', 'Business', '2024-05-12');
GO

-- Insert Accounts
INSERT INTO Banking.Accounts
(
    Customer_ID, Account_Number, Account_Type,
    Account_Open_Date, Account_Status, Account_Balance
)
VALUES
(1, 'ACC10001', 'Savings', '2024-01-15', 'Active', 50000),
(1, 'ACC10002', 'Fixed Deposit', '2024-03-10', 'Active', 100000),
(2, 'ACC10003', 'Savings', '2024-02-20', 'Active', 75000),
(2, 'ACC10004', 'Salary', '2024-04-01', 'Active', 35000),
(3, 'ACC10005', 'Current', '2024-03-25', 'Active', 120000),
(4, 'ACC10006', 'Savings', '2024-04-10', 'Active', 45000),
(4, 'ACC10007', 'Fixed Deposit', '2024-05-15', 'Active', 80000),
(5, 'ACC10008', 'Current', '2024-05-20', 'Inactive', 250000);
GO

-- Insert Transactions
INSERT INTO Banking.Transactions
(
    Account_ID, Transaction_Reference, Transaction_Type,
    Transaction_Amount, Transaction_Date,
    Transaction_Status, Description
)
VALUES
(1, 'TXN10001', 'Deposit', 10000, '2024-06-01 09:15:00', 'Successful', 'Cash deposit'),
(1, 'TXN10002', 'Withdrawal', 2500, '2024-06-02 11:30:00', 'Successful', 'ATM withdrawal'),
(2, 'TXN10003', 'Deposit', 20000, '2024-06-03 10:00:00', 'Successful', 'Fixed deposit funding'),
(3, 'TXN10004', 'Deposit', 15000, '2024-06-04 14:20:00', 'Successful', 'Salary credit'),
(3, 'TXN10005', 'Withdrawal', 3000, '2024-06-05 16:45:00', 'Failed', 'ATM withdrawal'),
(4, 'TXN10006', 'Deposit', 12000, '2024-06-06 09:00:00', 'Successful', 'Salary credit'),
(5, 'TXN10007', 'Transfer', 8000, '2024-06-07 12:10:00', 'Pending', 'Fund transfer'),
(5, 'TXN10008', 'Withdrawal', 5000, '2024-06-08 13:30:00', 'Successful', 'Branch withdrawal'),
(6, 'TXN10009', 'Deposit', 7000, '2024-06-09 15:00:00', 'Successful', 'Cash deposit'),
(7, 'TXN10010', 'Withdrawal', 4000, '2024-06-10 10:30:00', 'Successful', 'Online withdrawal'),
(8, 'TXN10011', 'Deposit', 25000, '2024-06-11 11:00:00', 'Successful', 'Business deposit'),
(8, 'TXN10012', 'Transfer', 10000, '2024-06-12 17:15:00', 'Failed', 'Fund transfer');
GO