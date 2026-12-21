-- SalesBottleneck.sql  

CREATE DATABASE IF NOT EXISTS retail;
USE retail;


DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
  OrderID VARCHAR(12) PRIMARY KEY, `Date` DATE, CustomerID VARCHAR(10), Region VARCHAR(10),
  ProductName VARCHAR(40), Category VARCHAR(30), Quantity INT, UnitPrice DECIMAL(12,2),
  TotalAmount DECIMAL(14,2), OrderStatus VARCHAR(12), SalesAgent VARCHAR(30)
);
LOAD DATA LOCAL INFILE 'C:/Users/ADMIN/Desktop/case study project/RegionalSales2025.csv' INTO TABLE sales
FIELDS TERMINATED BY ',' LINES TERMINATED BY '\r\n' IGNORE 1 LINES;

-- Results are saved as temporary tables (q1 ... q7) for this session.

-- Q1. Monthly sales trend across all regions (completed sales)
CREATE TEMPORARY TABLE q1_monthly_trend AS
SELECT DATE_FORMAT(`Date`,'%Y-%m') AS SalesMonth,
  SUM(CASE WHEN Region='East'  THEN TotalAmount ELSE 0 END) AS East,
  SUM(CASE WHEN Region='West'  THEN TotalAmount ELSE 0 END) AS West,
  SUM(CASE WHEN Region='North' THEN TotalAmount ELSE 0 END) AS North,
  SUM(CASE WHEN Region='South' THEN TotalAmount ELSE 0 END) AS South,
  SUM(TotalAmount) AS AllRegions
FROM sales WHERE OrderStatus='Completed'
GROUP BY SalesMonth;
SELECT * FROM q1_monthly_trend ORDER BY SalesMonth;

-- Q2. Percentage of cancelled and returned orders per region
CREATE TEMPORARY TABLE q2_region_status AS
SELECT Region, COUNT(*) AS TotalOrders,
  ROUND(100*SUM(OrderStatus='Cancelled')/COUNT(*),2) AS CancelledPct,
  ROUND(100*SUM(OrderStatus='Returned')/COUNT(*),2)  AS ReturnedPct,
  ROUND(100*SUM(OrderStatus<>'Completed')/COUNT(*),2) AS LostPct
FROM sales GROUP BY Region;
SELECT * FROM q2_region_status ORDER BY LostPct DESC;

-- Q3a. Top 3 regions by revenue loss
CREATE TEMPORARY TABLE q3a_region_loss AS
SELECT Region, SUM(TotalAmount) AS RevenueLost
FROM sales WHERE OrderStatus IN ('Cancelled','Returned')
GROUP BY Region ORDER BY RevenueLost DESC LIMIT 3;
SELECT * FROM q3a_region_loss ORDER BY RevenueLost DESC;

-- Q3b. Top 3 products by revenue loss
CREATE TEMPORARY TABLE q3b_product_loss AS
SELECT ProductName, Category, SUM(TotalAmount) AS RevenueLost
FROM sales WHERE OrderStatus IN ('Cancelled','Returned')
GROUP BY ProductName, Category ORDER BY RevenueLost DESC LIMIT 3;
SELECT * FROM q3b_product_loss ORDER BY RevenueLost DESC;

-- Q4. Average order value by category (completed orders)
CREATE TEMPORARY TABLE q4_category_aov AS
SELECT Category, COUNT(*) AS CompletedOrders, ROUND(AVG(TotalAmount),2) AS AvgOrderValue
FROM sales WHERE OrderStatus='Completed' GROUP BY Category;
SELECT * FROM q4_category_aov ORDER BY AvgOrderValue DESC;

-- Q5. Top 5 sales agents by completed revenue
CREATE TEMPORARY TABLE q5_top_agents AS
SELECT SalesAgent, Region, SUM(TotalAmount) AS CompletedRevenue
FROM sales WHERE OrderStatus='Completed'
GROUP BY SalesAgent, Region ORDER BY CompletedRevenue DESC LIMIT 5;
SELECT * FROM q5_top_agents ORDER BY CompletedRevenue DESC;

-- Q6. Category-wise completed sales and share of grand total
CREATE TEMPORARY TABLE q6_category_share AS
SELECT Category, SUM(TotalAmount) AS TotalSales,
  ROUND(100*SUM(TotalAmount)/SUM(SUM(TotalAmount)) OVER (),2) AS ContributionPct
FROM sales WHERE OrderStatus='Completed' GROUP BY Category;
SELECT * FROM q6_category_share ORDER BY TotalSales DESC;

-- Q7. Customers with 3 or more returns
CREATE TEMPORARY TABLE q7_frequent_returners AS
SELECT CustomerID, COUNT(*) AS ReturnCount, SUM(TotalAmount) AS ReturnedValue
FROM sales WHERE OrderStatus='Returned'
GROUP BY CustomerID HAVING COUNT(*) >= 3;
SELECT * FROM q7_frequent_returners ORDER BY ReturnCount DESC, ReturnedValue DESC;
