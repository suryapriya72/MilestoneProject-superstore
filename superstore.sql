use superstore;
SELECT * FROM superstore.superstore;
## Total profit
SELECT SUM(Profit) AS Total_Profit
FROM Superstore;

##Profit by region
SELECT Region, SUM(Profit) AS Region_Profit
FROM Superstore
GROUP BY Region
ORDER BY Region_Profit DESC;

## Top 10 profitable products
SELECT Product_Name, SUM(Profit) AS Product_Profit
FROM Superstore
GROUP BY Product_Name
ORDER BY Product_Profit DESC
LIMIT 10;

##Top 10 customers by sales
SELECT Customer_Name, SUM(Sales) AS Customer_Sales
FROM Superstore
GROUP BY Customer_Name
ORDER BY Customer_Sales DESC
LIMIT 10;

##Order count by state
SELECT State, COUNT(Order_ID) AS Orders
FROM Superstore
GROUP BY State
ORDER BY Orders DESC;

## Top 10 profitable products
SELECT Product_Name, SUM(Profit) AS Product_Profit
FROM Superstore
GROUP BY Product_Name
ORDER BY Product_Profit DESC
LIMIT 10;

## Monthly Revenue
SELECT 
    YEAR(STR_TO_DATE(Order_Date, '%Y-%m-%d')) AS Year,
    MONTH(STR_TO_DATE(Order_Date, '%Y-%m-%d')) AS Month,
    SUM(Sales) AS Monthly_Revenue
FROM Superstore
GROUP BY Year, Month
ORDER BY Year, Month;

 

## Shipping mode performance
SELECT Ship_Mode, SUM(Sales) AS Sales, SUM(Profit) AS Profit
FROM Superstore
GROUP BY Ship_Mode
ORDER BY Sales DESC;

##Profit Margin by Category
SELECT Category,
       SUM(Profit) / SUM(Sales) AS Profit_Margin
FROM Superstore
GROUP BY Category
ORDER BY Profit_Margin DESC;

## Order Count by State
SELECT State, COUNT(Order_ID) AS Orders
FROM Superstore
GROUP BY State
ORDER BY Orders DESC;

## Average Order Value (AOV)
SELECT AVG(Sales) AS Avg_Order_Value
FROM Superstore;

### Shipping Mode Performance
SELECT Ship_Mode,
       SUM(Sales) AS Sales,
       SUM(Profit) AS Profit,
       COUNT(Order_ID) AS Orders
FROM Superstore
GROUP BY Ship_Mode
ORDER BY Sales DESC;

## Sales by Sub-Category
SELECT Sub_Category, SUM(Sales) AS SubCategory_Sales
FROM Superstore
GROUP BY Sub_Category
ORDER BY Sub-Category_Sales DESC;

## Revenue
SELECT DATE_FORMAT(STR_TO_DATE(Order_Date, '%Y-%m-%d'), '%Y-%m') AS Month,
       ROUND(SUM(Sales), 2) AS Monthly_Revenue
FROM Superstore
WHERE Order_Date IS NOT NULL
GROUP BY DATE_FORMAT(STR_TO_DATE(Order_Date, '%Y-%m-%d'), '%Y-%m')
ORDER BY Month;


















