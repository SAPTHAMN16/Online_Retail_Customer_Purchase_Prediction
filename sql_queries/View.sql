use ecommerce;

# Monthly Sales View
CREATE VIEW Monthly_Sales AS
SELECT
DATE_FORMAT(Purchased_Date,'%Y-%m') AS Month,
ROUND(SUM(Revenue),2) AS Total_Revenue,
COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales
GROUP BY DATE_FORMAT(Purchased_Date,'%Y-%m');
#VIEW
SELECT * FROM Monthly_Sales;

# Customer Revenue View
CREATE VIEW Customer_Revenue AS
SELECT
Customer_ID,
COUNT(DISTINCT Order_ID) AS Total_Orders,
ROUND(SUM(Revenue),2) AS Total_Revenue
FROM sales
GROUP BY Customer_ID;
#VIEW
SELECT *
FROM Customer_Revenue
ORDER BY Total_Revenue DESC;