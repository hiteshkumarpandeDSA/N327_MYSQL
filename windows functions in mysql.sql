use noob_db;

CREATE TABLE sales(
    sales_employee VARCHAR(50) NOT NULL,
    fiscal_year INT NOT NULL,
    sale DECIMAL(14,2) NOT NULL,
    PRIMARY KEY(sales_employee,fiscal_year)
);

INSERT INTO sales(sales_employee,fiscal_year,sale)
VALUES('Bob',2016,100),
      ('Bob',2017,150),
      ('Bob',2018,200),
      ('Alice',2016,150),
      ('Alice',2017,100),
      ('Alice',2018,200),
       ('John',2016,200),
      ('John',2017,150),
      ('John',2018,250);

INSERT INTO sales(sales_employee,fiscal_year,sale)
VALUES('John',2019,600);


SELECT * FROM sales;

select fiscal_year,sum(sale)
from sales group by fiscal_year;

-- Windows Functions
SELECT 
    fiscal_year, 
    sales_employee,
    sale,
    SUM(sale) OVER (PARTITION BY fiscal_year) total_sales,
    MAX(sale) OVER (PARTITION BY fiscal_year) highest_sales_yearwise,
    FIRST_VALUE(sale) over(PARTITION BY fiscal_year),
    LAST_VALUE(sale) over(PARTITION BY fiscal_year)
    
FROM
    sales;
    
select fiscal_year,sales_employee,sale,
sum(sale) over(order by fiscal_year ASC) as running_total
from sales;
    
SELECT fiscal_year,sales_employee,sale,
    rank() over(order by sale desc) as my_rank,
    DENSE_RANK() over(order by sale desc) as my_dense_rank
from sales;

select fiscal_year,sales_employee,sale,
ROW_NUMBER() over(order by sale)
from sales;

select fiscal_year,sum(sale) from sales group by fiscal_year order by fiscal_year;

select fiscal_year, sum(sale) over(order by fiscal_year )
from sales;

-- LEAD() & LAG()
select LoanID,CustomerID,LoanAmount,
LEAD(LoanAmount) over(order by LoanAmount desc) as 'Next_Loan_Amount',
LAG(LoanAmount) over(order by LoanAmount desc) as 'Previous_Loan_Amount'
from loans;