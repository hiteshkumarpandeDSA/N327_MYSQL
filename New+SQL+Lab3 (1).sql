-- create database BankingDB; 

use noob_db;

show tables;

select *from transactions;

CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

describe Customers;

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

DESC Transactions;

-- to view the structure of table
desc Transactions;

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

DESCRIBE Loans;

Describe Accounts;
Describe Transactions;
describe Branches;
describe AccountBranches;
describe Loans;

ALTER TABLE Customers
ADD DateOfBirth DATE;

describe Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);


#########################################
-- Add Primary Keys
ALTER TABLE Accounts
ADD CONSTRAINT PK_Accounts
PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT PK_Transactions
PRIMARY KEY (TransactionID);

ALTER TABLE Branches
ADD CONSTRAINT PK_Branches
PRIMARY KEY (BranchID);

ALTER TABLE Loans
ADD CONSTRAINT PK_Loans
PRIMARY KEY (LoanID);

-- Add Required Columns


ALTER TABLE Transactions
ADD AccountID INT;

ALTER TABLE Loans
ADD CustomerID INT;


ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Accounts
ADD BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

SELECT * FROM ACCOUNTS;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

select * from customers;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

-- Insert 4 Records into Customers Table
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9988776655', '2000-09-20'),
(103, 'Amit', 'Patel', 'amit.patel@gmail.com', '9876500001', '1995-06-18'),
(104, 'Sneha', 'Joshi', 'sneha.joshi@gmail.com', '9876500002', '1997-09-12'),
(105, 'Rohan', 'Kulkarni', 'rohan.k@gmail.com', '9876500003', '1993-11-25');

-- Insert 4 Records into Accounts Table
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000),
(203, 103, 'Savings', 35000),
(204, 104, 'Current', 60000),
(205, 105, 'Savings', 45000);

desc Transactions;

drop table Transactions;

-- Insert 5 Records into Transactions Table
INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, '2025-05-10', 5000, 'Deposit'),
(302, 202, '2025-05-11', 2500, 'Withdraw'),
(303, 203, '2025-05-12', 10000, 'Deposit'),
(304, 204, '2025-05-13', 3000, 'Withdraw'),
(305, 205, '2025-05-14', 7000, 'Deposit');

select *from Transactions;

-- Insert 5 Records into Branches Table
INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1, 'Mumbai Branch', 'Andheri, Mumbai', '0221111111'),
(2, 'Pune Branch', 'Shivaji Nagar, Pune', '0202222222'),
(3, 'Nashik Branch', 'College Road, Nashik', '0253222222'),
(4, 'Nagpur Branch', 'Sitabuldi, Nagpur', '0712333333'),
(5, 'Navi Mumbai Branch', 'Vashi, Navi Mumbai', '0224444444');

select *from Branches;

select *from Loans;

desc Loans;

-- add new column to existing table i.e., Loans
alter table Loans add  CustomerID int;

-- Insert 5 Records into Loans Table
INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(301, 500000, 8.50, '2025-01-15', '2030-01-15', 101),
(302, 300000, 9.25, '2025-02-10', '2028-02-10', 102),
(303, 750000, 8.75, '2025-03-20', '2032-03-20', 103),
(304, 250000, 10.00, '2025-04-05', '2029-04-05', 104),
(305, 1000000, 7.95, '2025-05-12', '2035-05-12', 105);

select *from Loans;

-- task:1-View Complete Customer Information
select *from customers;

-- task:2-View Only Required Customer Details
select FirstName,LastName,Email,Phone
from customers;

-- task:3-Retrieve only the following details from the Accounts table: 
-- AccountID, AccountType, and Balance.
SELECT AccountID,AccountType,Balance
FROM ACCOUNTS;

-- Task 2: Investigate Specific Customer Transactions
select *
from ACCOUNTS
WHERE AccountType='Saving';

select *
from ACCOUNTS
WHERE AccountType='Over Draft';

select *
from ACCOUNTS
WHERE AccountType='Current';


select *from Accounts where Balance>25000;

select *from Accounts where Balance<=45000;

-- Retrieve Transactions Between Specific Amounts between 30000 and 45000
select *from Accounts where Balance between 30000 and 45000;

-- Retrieve Records for Selected Customers:101
select *from customers where customerId=101;

-- Retrieve Records for Selected Customers:101,103,105
-- 'in' operator with where clause:To fetch multiple records from same column
select *from customers where customerId in (101,103,105);

select *from customers;
-- Task:5-Search Customers Using Partial Name Matching
select *from customers where FirstName LIKE 'A%';

select *from customers where FirstName LIKE 'A___';

-- FIRSTNAME endswith 't'--'%t'
select *from customers where FirstName LIKE '%t';

-- Firstname '_a%'
select *from customers where FirstName LIKE '_a%';

-- last second character is 'a'
select *from customers where FirstName LIKE '%a_';

-- last third character is 't'
select *from customers where FirstName LIKE '%t__';

-- fetch the records where firstname have only 4 characters--
select *from customers where FirstName LIKE '____';

# Group by Clause--To sort the table with the help of column values either in 
-- ASC(ascending order)/DESC(descending order)
-- Order by clause by default sort column values in ascending order without specifying ASC keyword.
select *from customers
order by FirstName;

select *from customers
order by FirstName ASC;

select *from customers
order by DateOfBirth DESC;

-- Display the Accounts with highest balance
SELECT *
FROM Accounts
order by Balance desc;

SELECT *FROM Accounts where AccountID=205;

SET SQL_SAFE_UPDATES=0;

update  Accounts
set AccountType='Saving'
where AccountID in (203,205);

SELECT *FROM Accounts;

-- DISTINCT->to get unique values from any column of table. --
select DISTINCT AccountType from Accounts;

-- top 3 highest balance
select * from Accounts order by Balance desc limit 3;

-- Least/Lowest 5 balance
select *from Accounts order by Balance limit 5;

-- OFFSET <no. of rows>: skips the number of rows from selected rows(LIMIT row_number)--
select * from transactions order by Amount desc limit 3 offset 1;

-- Fetch the second highest amount from transactions table--
select *from transactions order by Amount desc limit 1 offset 1;

-- Fetch the second lowest amount from transactions table--
select *from transactions order by Amount ASC LIMIT 1 OFFSET 1;

-- Skip the first 3 transaction records and display the next 4 records
SELECT *from transactions limit 4 offset 3;

# Task 4: Identify Missing Banking Information

-- 1) Find Customers Without Phone Numbers
select *from Customers where Phone is null;

-- 2) Find the Customers with Phone Numbers
select *from Customers where Phone is not null;

-- 3) Find Customers Having Email Addresses
select FirstName,Email
from Customers
where Email is not null;

-- 4) Find the customer without email address
select FirstName,Email
from Customers
where Email is null;

-- 5) Display all accounts where balance information is available
select *
from Accounts
where balance is not null;

-- Task 5: Categorize Customer Accounts Based on Balance
-- 1) Categorize Accounts Using Balance
select AccountID,Balance,
    CASE
        WHEN Balance>=50000 then "Premium Account"
        WHEN  Balance>=2500 then 'Standard Account'
        else "Basic Account"
        end as 'AccountCategory'
from Accounts;

## Aggregation functions in sql
/*
1) sum() : addtion of values of any numeric columns
2) count(): count the number of rows of any columns.
3) min(): returns minimum values of any columns.
4) max(): it returns maximum values from any columns.
5) avg(): it returns average of any numeric columns.
*/

select *from customers;

-- Number of customers
select count(CustomerID) as 'Number of Customers' from Customers;

-- get the maximum loan--
select max(LoanAmount) as 'Highest_Loan' from loans;

-- get the minimum loan amount from loans table--
select min(LoanAmount) as 'Lowest_Loan_Amount' from loans;

-- get the average loan amount--
select round(avg(LoanAmount),0) as 'Average_Loan_Amount' from loans;

select round(56.5999999,2) from dual;

-- Groupby()
select *from Accounts;

select AccountType,sum(balance)
from Accounts
group by AccountType order by sum(balance) desc;

select *from transactions;

select TransactionType,sum(Amount) from transactions 
group by TransactionType 
having TransactionType='Withdraw';

select TransactionType,sum(Amount) as 'Minimum Amount'
from transactions where TransactionType='Withdraw'
group by TransactionType;

select TransactionType,round(avg(Amount),0) as 'Average Amount'
from transactions group by TransactionType;


## windows functions
