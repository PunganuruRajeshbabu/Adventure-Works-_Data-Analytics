use project_1;
show tables;
select * from final_sales;


-- 1. Null Value Count per Column
select
    SUM(Product_Key is NULL) AS ProductKey_nulls,
    SUM(CustomerKey is NULL) AS CustomerKey_nulls,
    SUM(SalesAmount is NULL) AS SalesAmount_nulls
from final_sales;


-- 2. Sales by Year
select Year, round(SUM(SalesAmount)) AS total_sales
from final_sales
group by year
Order by year;


-- 3. Monthly wise sales 
select
	monthname,
    round(sum(total_sales)) as total_sales,
    rank() over(order by sum(total_sales) desc) as sales_rank
    from final_sales
    group by monthname
    order by sales_rank asc;

-- 4. Customer life-time values
select 
    Customer_fullname,
    round(SUM(SalesAmount)) as total_revenue,
    round(SUM(Profit)) as total_profit,
    COUNT(*) as total_orders
from final_sales
group by Customer_fullname
order by total_revenue DESC
 limit 100;

-- 5. Customers with the LEAST number of orders (absolute least)
select 
    customer_fullname,
    COUNT(*) AS total_orders
from final_sales
group by Customer_fullname
having COUNT(*) = 1;

-- 6. Top 10 best performing product 
SELECT 
    Product_Name,
    SUM(orderQuantity) AS total_quantity_sold
FROM final_sales
GROUP BY Product_Name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- 7. compairison of sales vs cost and profit earned
SELECT 
    round(SUM(SalesAmount)) AS total_sales,
    round(SUM(TotalProductCost)) AS total_cost,
    round(SUM(SalesAmount - TotalProductCost)) AS profit
FROM final_sales;

-- 8. sales by country
SELECT 
    country,
    ROUND(SUM(SalesAmount)) AS CountryWiseSales
FROM final_sales
GROUP BY country;

-- 9. Find Sales by Financial Quarter
SELECT FinancialQuarter, SUM(SalesAmount) AS TotalSales
FROM final_sales
GROUP BY FinancialQuarter
ORDER BY FinancialQuarter;

-- 10. Total Sales for Each Product.
SELECT product_name, round(SUM(SalesAmount)) AS TotalSales
FROM final_sales
GROUP BY product_name;

-- 11. Total sales by Quarter.
SELECT Quarter, SUM(SalesAmount) AS QuarterSales
FROM final_sales
GROUP BY Quarter
ORDER BY Quarter;

-- 12. Total number of order placed.
SELECT COUNT(DISTINCT SalesOrderNumber) AS TotalOrders
FROM final_sales;

-- 13. average order quantity.
SELECT AVG(OrderQuantity) AS Avg_Quantity
FROM final_sales;

-- 14. Total profit
select round(sum(profit)) as total_profit
from final_sales;

-- 15 sales_territory wise sales and profit
select 
sales_territory_group,
sum(total_sales) as total_Sales,
sum(profit) as total_profit
from final_sales
group by sales_territory_group;

-- 16 region wise sales and profit
select
region,
sum(total_sales) as total_sales,
round(sum(profit)) as total_profit
from final_sales
group by region;



ALTER TABLE final_sales
modify COLUMN customer_fullname varchar(100),
modify column product_name varchar(100),
modify column subcategory varchar(100),
modify column region varchar(100),
modify column country varchar(100),
modify column sales_territory_group varchar(100),
modify column ProductStandardCost float,
modify column UnitPrice float,
modify column SalesAmount float,
modify column extendedAmount float,
modify column TaxAmt float,
modify column Freight float,
modify column TotalProductCost float,
change column categorykey  category varchar(100),
modify monthname varchar(50),
modify column  profit float,
modify column month varchar(100),
modify column quarter varchar(100),
modify column yearmonth varchar(100),
modify column weekdayname varchar(100),
modify column  FinancialQuarter varchar(50);

select `production cost`,  ProductStandardCost from final_sales;
alter table final_sales
drop column `sales amount`;




