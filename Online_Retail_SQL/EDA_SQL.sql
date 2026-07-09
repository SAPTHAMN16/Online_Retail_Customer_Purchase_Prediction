use ecommerce;

# Top 10 Products by Quantity Sold
SELECT
    Product_Name,
    SUM(Quantity) AS Quantity_Sold
FROM sales
GROUP BY Product_Name
ORDER BY Quantity_Sold DESC
LIMIT 10;
#BUSINESS INSIGHT:
# Identifies products with the highest demand, which may differ from the highest-revenue products.

# Monthly Revenue Trend
SELECT
    DATE_FORMAT(Purchased_Date, '%Y-%m') AS Month,
    ROUND(SUM(Revenue),2) AS Monthly_Revenue
FROM sales
GROUP BY Month
ORDER BY Month;
# BUSINESS INSIGHT:
# Identifies sales trends and seasonality.
# Helps forecast future revenue and plan inventory

# Top 10 Customers by Revenue
SELECT
    Customer_ID,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM sales
GROUP BY Customer_ID
ORDER BY Total_Revenue DESC
LIMIT 10;
# BUSINESS INSIGHT:
# High-value customers should be targeted with loyalty programs and personalized offers.

# Top 10 Products by Revenue
SELECT
    Product_Name,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM sales
GROUP BY Product_Name
ORDER BY Total_Revenue DESC
LIMIT 10;
# BUSINESS INSIGHT:
# These products drive business growth and should be prioritized in inventory and marketing.

# Country-wise Revenue
SELECT
    Country,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM sales
GROUP BY Country
ORDER BY Total_Revenue DESC;
# BUSINESS INSIGHT:
# Identifies the company's strongest and weakest markets

# Average Order values
SELECT
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value
FROM sales;
# BUSINESS INSIGHT:
# AOV is a key performance indicator for measuring customer spending.
# Businesses can increase AOV through cross-selling and bundle offers.

# Monthly Order Volume
SELECT
    DATE_FORMAT(Purchased_Date, '%Y-%m') AS Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales
GROUP BY Month
ORDER BY Month;
# BUSINESS INSIGHT:
# Shows customer demand trends over time.
# Useful for staffing and inventory planning.

# Product Sales Performance
SELECT
    Product_Name,
    SUM(Quantity) AS Total_Quantity_Sold
FROM sales
GROUP BY Product_Name
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;
# BUSINESS INSIGHT:
# High-volume products should be kept well stocked.
# Useful for inventory management and supplier planning.

# Customer Purchase Frequency
SELECT
    Customer_ID,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales
GROUP BY Customer_ID
ORDER BY Total_Orders DESC
LIMIT 10;
# BUSINESS INSIGHT:
# Frequent customers are more likely to become loyal customers.
# Businesses can reward them with exclusive discounts or membership benefits.
