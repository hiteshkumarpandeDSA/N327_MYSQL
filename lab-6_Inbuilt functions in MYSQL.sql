use noob_db;

show tables;

-- To display the customers table
select *from customers;

-- To display FirstName in Uppercase()
select FirstName,upper(FirstName) from customers;

-- To display all customerName in lowercas
select FirstName,lower(FirstName) from customers;
-- Find the total number of characters in each customer FirstName .
select FirstName,LENGTH(FirstName) from customers;
-- Display the first 3 characters of customer FirstName
select left(FirstName,3) from customers;
-- Combine the FirstName and LastName 
select FirstName,LastName, CONCAT(FirstName," ",LastName) as 'Full_Name'
from customers;



# 1) STRING Functions

-- a) CONCAT--> combines two or more strings into one
select FirstName,LastName, CONCAT(FirstName," ",LastName) as 'Full_Name'
from customers;
-- b) substr() / SUBSTRING() --> Extracts a portion of text starting at a specific position
select substr(FirstName,-1,1) from customers;

-- c) LEFT(STR,len) or RIGHT(STR,LEN): 
-- Extracts a set number of characters from the start or end of a string.
SELECT *FROM BRANCHES;
select left(BranchName,3) as "City_Code" from Branches;

-- INSTR():Returns the starting position of the first occurrence of a substring (0 if not found).
select instr("Mumbai","b") from dual;
select BranchName,left(BranchName,3),instr(BranchName,left(BranchName,3)) from Branches;

-- Reverese(): returns the string in reverse order
-- UPPER(): Make all characters of string in uppercase
-- LOWER(): make all charcaters of string in lowercase
-- LENGTH(): It will return number of charcaters of string
select FirstName,upper(FirstName),reverse(FirstName),lower(FirstName),length(FirstName)
from Customers;

## 2) Math Functions
select *from loans;

-- round()
select InterestRate,round(InterestRate),round(InterestRate,1) from loans;

select InterestRate,round(InterestRate) from loans where LoanAmount=750000;
-- CEIL(): Returns the smallest integer greater than or equal to a number.
SELECT ceil(1.2) from dual;
SELECT CEIL(1256.25) AS Ceiling_Value;
-- FLOOR(): Returns the largest integer less than or equal to a number.
SELECT 
    InterestRate, floor(InterestRate),ceil(InterestRate)
FROM
    loans;
-- ABS()
-- Purpose: Returns the absolute (positive) value of a number.
SELECT ABS(-1400) from dual;

--  MOD(): Returns the remainder after dividing one number by another.
select MOD(10,7) FROM dual;

 # DATE FUNCTIONS
 
 -- 1) Display system date
 select curdate();
 
 -- 2) current date and time
 select now();
 
 -- 3) Year(date columns)
 select 
 DateOfBirth,YEAR(DateOfBirth)
 from customers;
 
 -- 4) Month(date columns)
  select 
 DateOfBirth,MONTH(DateOfBirth)
 from customers;

-- 5) MonthName(date columns)
 select 
 DateOfBirth,monthname(DateOfBirth)
 from customers;

-- 6) DATEDIFF(): Calculate the number of days between two days
select datediff(curdate(),'1991-11-27') from dual;

select datediff(curdate(),DateOfBirth) from customers;

## Comparision Operator:>,<,>=,<=,=,!=

-- 1) Categorize customers as Adult or Young based on their birth year.
select YEAR(DateOfBirth),
    if(year(DateOfBirth)<=1995,"Adult",'Young') as Category
from customers;

-- 2) Display 'Not Available' if a phone number is NULL.
insert into Customers values(109,'Ishwar','Rai','Ishwar.R@gmail.com',null,'1996-12-18');

select *from Customers;

select FirstName,ifnull(Phone,'Not Available') as 'Phone_Number'  from Customers;

-- Find the latest birth
select greatest(DateOfBirth)
from Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25',
'2012-11-26'
) AS LatestBirthDate;

-- Find the earliest birth
SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25',
'2012-11-26'
) AS EarlieastBirthDate;

SELECT GREATEST(456,57,9,34,09,89,-1) ,LEAST(456,57,9,34,09,89,-1) FROM DUAL;

SELECT max(LoanAmount) as 'Highest Loan Amount',min(LoanAmount) as 'Lowest Loan Amount' FROM LOANS;

-- 
SELECT
    FirstName,
    NULLIF(FirstName,'Ashok') AS Result
FROM Customers;

## Task 2: Analyze Overall Banking Performance ##

-- 1) 
select AccountType, sum(Balance) as 'Total_Balance_Accountwise' from Accounts group by AccountType;

select 
AccountType, max(Balance) as 'Highest_Balance_Accountwise',
min(Balance) as 'Lowest_Balance_Accountwise' ,avg(Balance) as 'Average_Balance_Accountwise'
from Accounts group by AccountType;

-- 2) Calculate the average balance maintained across all customer 
-- accounts to understand the typical amount held by customers.
select round(avg(Balance)) from Accounts;

-- 3) Identify highest balance across all customers;
select max(Balance) as 'Highest Balance',min(Balance) as 'Lowest Balance'
from Accounts;

-- 4) Find the number of customers;
select count(*) as 'Number of Customers' from customers;

select count(AccountID) as 'Number of Accounts' from Accounts;

## Task 4: Identify High-Performing Categories
-- 1) 
select AccountType,sum(Balance)
from Accounts
group by AccountType
having sum(Balance)>1200000;



-- 