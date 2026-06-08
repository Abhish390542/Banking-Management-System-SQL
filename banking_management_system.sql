

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    "First Name" TEXT,
    "Last Nmae" TEXT,
    Phone_Number TEXT,
    Email TEXT,
    Adress TEXT
);

CREATE TABLE Branches (
    branch_id INTEGER PRIMARY KEY AUTOINCREMENT,
    branch_name TEXT,
    city TEXT
);

CREATE TABLE Accounts (
    account_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER,
    branch_id INTEGER,
    account_type TEXT,
    balance REAL,
    opening_date TEXT
);

CREATE TABLE Tranaction (
    Transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,
    account_id INTEGER,
    transaction_type TEXT,
    amount REAL,
    transaction_date TEXT
);

CREATE TABLE Loans (
    Loan_id INTEGER PRIMARY KEY AUTOINCREMENT,
    Customer_id INTEGER,
    Loan_amount REAL,
    intrest_rate REAL,
    Loan_status TEXT
);



INSERT INTO Customers
("First Name","Last Nmae",Phone_Number,Email,Adress)
VALUES
('Abhishek','Iyer','9876543210','abhishek@gmail.com','Thane'),
('Blue','Black','9876543211','blue@gmail.com','Mumbai'),
('Green','Gray','9876543212','green@gmail.com','Navi Mumbai'),
('Red','Yellow','9876543213','red@gmail.com','Pune'),
('Orange','Pink','9876543214','orange@gmail.com','Mumbai');

INSERT INTO Branches
(branch_name,city)
VALUES
('Andheri Branch','Mumbai'),
('Thane Branch','Thane'),
('Vashi Branch','Navi Mumbai');

INSERT INTO Accounts
(customer_id,branch_id,account_type,balance,opening_date)
VALUES
(1,2,'Savings',25000,'2025-01-15'),
(2,1,'Current',50000,'2025-02-01'),
(3,3,'Savings',15000,'2025-03-10'),
(4,1,'Savings',75000,'2025-01-20'),
(5,2,'Current',40000,'2025-04-05');

INSERT INTO Tranaction
(account_id,transaction_type,amount,transaction_date)
VALUES
(1,'Deposit',5000,'2025-06-01'),
(1,'Withdrawal',2000,'2025-06-02'),
(2,'Deposit',10000,'2025-06-03'),
(3,'Deposit',3000,'2025-06-04'),
(4,'Withdrawal',1500,'2025-06-05');

INSERT INTO Loans
(Customer_id,Loan_amount,intrest_rate,Loan_status)
VALUES
(1,500000,8.5,'Active'),
(2,300000,9.0,'Active'),
(3,200000,7.5,'Closed'),
(4,750000,8.0,'Active'),
(5,100000,10.0,'Closed');


-- Total Bank Balance
SELECT SUM(balance) AS Total_Bank_Balance
FROM Accounts;

-- Average Balance
SELECT AVG(balance) AS Average_Balance
FROM Accounts;

-- Highest Balance
SELECT MAX(balance) AS Highest_Balance
FROM Accounts;

-- Lowest Balance
SELECT MIN(balance) AS Lowest_Balance
FROM Accounts;

-- Total Customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Total Transactions
SELECT COUNT(*) AS Total_Transactions
FROM Tranaction;

-- Total Loan Amount
SELECT SUM(Loan_amount) AS Total_Loan_Amount
FROM Loans;

-- Active Loans
SELECT COUNT(*) AS Active_Loans
FROM Loans
WHERE Loan_status='Active';

-- Accounts by Type
SELECT
    account_type,
    COUNT(*) AS Total_Accounts
FROM Accounts
GROUP BY account_type;

-- Transactions by Type
SELECT
    transaction_type,
    COUNT(*) AS Total_Transactions
FROM Tranaction
GROUP BY transaction_type;

-- Loans by Status
SELECT
    Loan_status,
    COUNT(*) AS Total_Loans
FROM Loans
GROUP BY Loan_status;



SELECT
    c."First Name",
    c."Last Nmae",
    a.account_type,
    a.balance
FROM Customers c
JOIN Accounts a
ON c.customer_id = a.customer_id;

SELECT
    b.branch_name,
    SUM(a.balance) AS Total_Balance
FROM Branches b
JOIN Accounts a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id;


CREATE VIEW Account_Summary AS
SELECT
    account_id,
    account_type,
    balance
FROM Accounts;

SELECT * FROM Account_Summary;


SELECT *
FROM Accounts
WHERE balance >
(
    SELECT AVG(balance)
    FROM Accounts
);


SELECT
    account_id,
    balance,
    RANK() OVER (ORDER BY balance DESC) AS Rank_Position
FROM Accounts;
