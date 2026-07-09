use ecommerce;

# Top 10 Most Valuable Customers
SELECT
    Customer_ID,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM sales
GROUP BY Customer_ID
ORDER BY Total_Revenue DESC
LIMIT 10;
# BUSINESS INSIGHT:
# A small group of customers often contributes a large share of revenue.
# Offer loyalty rewards and personalized promotions to retain these customers.

# Customer Lifetime values
SELECT
    Customer_ID,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Lifetime_Value
FROM sales
GROUP BY Customer_ID
ORDER BY Lifetime_Value DESC;
# BUSINESS INSIGHT:
# Customers with a high lifetime value deserve priority in retention strategies.
# They are more profitable than one-time buyers.

# High Value Orders
SELECT
Order_ID,
ROUND(SUM(Revenue),2) AS Order_Value
FROM sales
GROUP BY Order_ID
ORDER BY Order_Value DESC
LIMIT 10;
# BUSINESS INSIGHT:
# High-value orders reveal purchasing patterns.
# Useful for identifying opportunities to increase average basket size.

# Best Selling Products by Quantity Sold
SELECT
Product_Name,
SUM(Quantity) AS Quantity_Sold
FROM sales
GROUP BY Product_Name
ORDER BY Quantity_Sold DESC
LIMIT 10;
#BUSINESS INSIGHT:
# High-demand products require strong inventory management.
# These products can also be used for promotional campaigns.

# Most Proftable Product
SELECT
Product_Name,
ROUND(SUM(Revenue),2) AS Revenue
FROM sales
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 10;
# BUSINESS INSIGHT
# Products with the highest revenue deserve priority in marketing and inventory planning.

# Repeat Customers
SELECT
Customer_ID,
COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales
GROUP BY Customer_ID
HAVING COUNT(DISTINCT Order_ID) > 1
ORDER BY Total_Orders DESC;
# BUSINESS INSIGHT:
# Repeat customers indicate customer loyalty.
# Increasing repeat purchases generally costs less than acquiring new customers.

# Monthly Growth
SELECT
DATE_FORMAT(Purchased_Date,'%Y-%m') AS Month,
ROUND(SUM(Revenue),2) AS Revenue
FROM sales
GROUP BY Month
ORDER BY Month;
# BUSINESS INSIGHT:
# Helps identify seasonal patterns and periods of growth or decline.
# Useful for forecasting future sales.
