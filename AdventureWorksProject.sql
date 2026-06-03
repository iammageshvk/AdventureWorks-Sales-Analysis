create database AdventureWorksProject;

use AdventureWorksProject;

select count(*) from SalesData;

select * from salesdata limit 10;

-- Total Sales ;
Select round(sum(SalesAmount),2) AS Total_Sales from Salesdata;

-- Total Profit ;
Select round(Sum(SalesAmount - ProductionCost),2) As total_profit from Salesdata;

-- Sales by year ;
Select year,
        round(sum(salesamount),2) as total_sales
from salesdata
group by year
order by year;

-- Monthly Trend;
select monthname,
round(Sum(salesamount),2) as total_sales
from salesdata
group by monthname
order by min(month);

-- Top 10 Customers;
Select customerFullName,
round(Sum(salesamount),2) as Total_sales
from salesdata
group by customerfullname
order by Total_sales desc limit 10;

-- Top Products;
select productname,
round(sum(salesamount),2) as total_sales
from salesdata
group by productname
order by total_sales desc limit 10;

-- Quarterly sales;
select quarter,
round(sum(salesamount),2)as total_sales
from salesdata
group by quarter;

-- Additional;

-- Sales by region;	1``1
select salesterritorykey,
round(sum(salesamount),2) from salesdata
group by salesterritorykey;

-- Average order value;
select round(avg(salesamount),2) as avg_order_value from salesdata;