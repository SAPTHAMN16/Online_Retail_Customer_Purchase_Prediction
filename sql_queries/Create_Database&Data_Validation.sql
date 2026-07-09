CREATE DATABASE ecommerce;

USE ecommerce;

# Check Total Number of Records
SELECT COUNT(*) AS Total_Records
FROM sales;
# BUSINESS INSIGHT:
# Confirms that all records were successfully imported.
# Helps identify missing rows during data migration.

# View Sample Data
SELECT *
FROM sales
LIMIT 10;
#BUSINESS INSIGHT:
# Ensures all columns contain expected values.
# Useful for an initial quality check

# Check Data Types
DESCRIBE sales;

# Check For Null Values
SELECT
SUM(Order_ID IS NULL) AS OrderID_Null,
SUM(Product_ID IS NULL) AS ProductID_Null,
SUM(Product_Name IS NULL) AS ProductName_Null,
SUM(Customer_ID IS NULL) AS CustomerID_Null,
SUM(Revenue IS NULL) AS Revenue_Null
FROM sales;
# BUSINESS INSIGHT:
# Missing values can negatively impact reporting and machine learning models.
# Identifies columns requiring data cleaning.

# Check Duplicate Orders
SELECT
Order_ID,
COUNT(*) AS Duplicate_Count
FROM sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;
# BUSINESS INSIGHT
# Multiple rows for the same order may be valid if an order contains several products.
# Helps identify unintended duplicate records.

# Check Date Range
SELECT
MIN(Purchased_Date) AS First_Order,
MAX(Purchased_Date) AS Last_Order
FROM sales;
# BUSINESS INSIGHT:
# Confirms the period covered by the dataset.
# Helps define historical and future windows for predictive modeling.

# Find Negative Quantities
SELECT *
FROM sales
WHERE Quantity < 0;
# BUSINESS INSIGHT:
# Negative quantities usually indicate product returns or cancellations.
# These records may require separate analysis.

# Check Revenue Calculation
SELECT
Order_ID,
Quantity,
Unit_Price,
Revenue,
(Quantity * Unit_Price) AS Calculated_Revenue
FROM sales
LIMIT 20;
# BUSINESS INSIGHT:
# Confirms that the Revenue column is calculated correctly.
# Detects inconsistencies caused by incorrect calculations.

# Find Customers with No Revenue
SELECT
Customer_ID,
SUM(Revenue) AS Total_Revenue
FROM sales
GROUP BY Customer_ID
HAVING Total_Revenue = 0;

# Check Customer Purchase Frequency
SELECT
Customer_ID,
COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales
GROUP BY Customer_ID
ORDER BY Total_Orders DESC;
# BUSINESS INSIGHT:
# Highlights repeat customers.
# Supports customer loyalty analysis.