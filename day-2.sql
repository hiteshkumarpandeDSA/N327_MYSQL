-- to see the database -- 
show DATABASES;

-- to create database
-- CREATE DATABASE bankingdb;-- 

-- command to delete database
drop database bankingdb;

CREATE DATABASE noob_db;

-- to select database
use noob_db;

-- DDL COMMANDS
drop table employee;
-- create table
CREATE table  EMPLOYEE (
    id int,name varchar(10)
);
-- to see the list of  tables in database
SHOW tables;

-- to show the structure of table --
-- syntax: desc <table_name>;
describe employee;

-- to see the defination of tables--
show create table employee;

-- to drop table --
drop table employee;

-- create table
CREATE TABLE  IF NOT EXISTS EMPLOYEE
(
    ID INT,NAME VARCHAR(50),
    SALARY DOUBLE,HIRING_DATE DATE
);

-- syntax 1: to insert record one by one into a table--
insert into employee values(1,'Shashank',500000,'2021-09-15');
insert into employee values(2,'Jay',400000,'2022-11-20');

-- insert multiple records within table--
insert into employee values
(3,'Gaurav',300000,'2023-01-23'),(4,'Kamal',350000,'2021-08-18'),(5,'Durgesh',60000,'2020-04-01');

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

describe Accounts;

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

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

CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

DESCRIBE Customers;

-- to add new columns in existing table --
-- syntax: Alter table <table_name> ADD <column_name> <datatype><size>; --
ALTER TABLE Customers
ADD DateOfBirth DATE;

-- to modify the datatype and size of existing table--
ALTER table Customers
modify CustomerID varchar(100);

desc Accounts;

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

insert into Accounts VALUES (101,'Saving',1000);

insert into Accounts VALUES (102,'Over Draft',999);

insert into Accounts VALUES (103,'Current',500);


select *from AccountBranches;

desc AccountBranches;

insert into AccountBranches VALUES('2024-11-14'),('2002-09-30'),('2023-09-08');

drop table AccountBranches;

desc Customers;

-- Add Primary key constraint after creating tables--

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

desc Accounts;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

DESC Customers;


insert into Customers
values(101,'Rahul','Kumar','rahul.kumar@gmail.com',8805887556,'1997-08-11'),
(102,' ','Jaykishan','gaurav_jaykishan@gmail.com',9518767137,'2010-02-11');

insert into Customers
values(103, ,'hema','patle','patle.hema@gmail.com','2020-04-14');

select *from Customers;


desc Customers;

desc Accounts;

-- Add constraints with minimum balance with 1000 in Accounts TABLE --
ALTER TABLE Accounts ADD CONSTRAINT chk_balance CHECK (Balance>=1000);

select *from Accounts;

-- Error Code: 3819. Check constraint 'chk_balance' is violated. --
insert into Accounts values(102,"Current",999,101);

insert into Accounts values(103,"Saving",1001,102);

show tables;


CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

desc AccountBranches;

-- add NOT NULL constraints to any column of existing table --
ALTER TABLE AccountBranches MODIFY AssignmentDate DATE NOT NULL;


desc Customers;

ALTER TABLE Customers MODIFY DateOfBirth DATE NOT NULL;

desc Accounts;

ALTER TABLE Accounts
ADD CustomerID INT;

desc Customers;

alter table Customers modify CustomerID int;

desc Accounts;

desc Customers;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);


select *from Accounts;




-- Error Code: 3780. Referencing column 'CustomerID' and referenced column 'CustomerID' in foreign key constraint 'FK_Accounts_Customers' are incompatible.	0.000 sec

desc Accounts;

desc Customers;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

select *from Customers;

-- Error Code: 1062. Duplicate entry 'jay.B@gmail.com' for key 'customers.uq_Email'	0.000 sec--

insert into Customers values(103,"Jay","Bhanushali","jay.B@gmail.com",9871234657,"2012-04-18"),
(104,"Hemant","Biswas","jay.B@gmail.com",9810024232,"2012-04-18");



### DML COMMANDS
SHOW TABLES;

SELECT *FROM Customers;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(103,'Ashok','Kumar','ashok.k@gmail.com','9881002344','1999-02-27'),
(104,'Raju','Kohli','raju_k@gmail.com','8805776553','2002-12-12');

select *from Accounts;
select *from Customers;

INSERT INTO Customers values(102,'Amit','Badana','Amit.B@gmail.com','6386434230','1994-04-12'),
(105,'Bhushan','Jhadav','Bhushan.J@gmail.com','9088123450','1992-12-12'),
(106,'Chetan','Kharpuriya','Chetan_K@gmail.com','9371024567','2006-05-10'),
(107,'Durgesh','Patel','Durgesh.P@gmail.com','8805886556','1999-03-15'),
(108,'Evan','Joseph','Evan.J@gmail.com','9776543678','1992-01-01');

set SQL_SAFE_UPDATES=0;

-- Delete records from table
delete from Customers where CustomerID=102;


DELETE FROM ACCOUNTS;

DESC ACCOUNTS;

INSERT INTO ACCOUNTS(AccountID,AccountType,Balance,CustomerID)
VALUES 
(1001,'Saving',500000,103),
(1002,'Current',1500000,105),
(1003,'Over Draft',1200000,102),
(1004,'Saving',550000,101),
(1005,'Current',2000000,104);

select *from ACCOUNTS;

SELECT *FROM Customers;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

UPDATE Customers
SET FirstName='Raja'
where CustomerID=104;

-- Single row filter --
select * from Customers where CustomerID=104;

-- 'in' clause is used to filter multiple records from same table of same columns--
select *from Customers where CustomerID in (104,105,106);

select *from Customers;

UPDATE Customers
set Email='rahul.sharma@gmail.com'
where CustomerID=101;

-- Verify all updated records using SELECT queries
select *from Accounts;


CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);



select *from Transactions;



delete from Transactions

-- Modify the balance of AccountID 1001 to 30000 
UPDATE Accounts
SET balance=30000
where AccountId=1001;












