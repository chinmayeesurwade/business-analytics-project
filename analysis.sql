CREATE DATABASE ecommerce_project;
USE ecommerce_project;
SELECT * FROM superstore;
SELECT `Region` FROM superstore;
SELECT `Order Date` FROM superstore;
SELECT `Product Name` FROM superstore;
SELECT `Customer Name` FROM superstore;

SELECT 
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit,
ROUND(AVG(`Profit Margin`),2) AS Avg_Profit_Margin
FROM superstore;

SELECT * FROM superstore LIMIT 5;  



SELECT 
Category,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;




SELECT 
`Sub-Category`,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit ASC;





SELECT 
Discount,
ROUND(AVG(Profit),2) AS Avg_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount