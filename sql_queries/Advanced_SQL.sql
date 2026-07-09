use ecommerce;

# WINDOW FUNCTION - Running Total
SELECT
    DATE_FORMAT(Purchased_Date,'%Y-%m') AS Month,
    ROUND(SUM(Revenue),2) AS Monthly_Revenue,
	ROUND(
        SUM(SUM(Revenue))
        OVER(
            ORDER BY DATE_FORMAT(Purchased_Date,'%Y-%m')
        ),2
    ) AS Running_Total
FROM sales
GROUP BY Month
ORDER BY Month;
# BUSINESS INSIGHT:
# Shows cumulative business growth over time
# Helps management monitor progress toward revenue targets

# RANK - rank products based on revenue
SELECT
Product_Name,
ROUND(SUM(Revenue),2) AS Total_Revenue,
RANK() OVER(
ORDER BY SUM(Revenue) DESC
) AS Product_Rank
FROM sales
GROUP BY Product_Name;
# BUSINESS INSIGHT:
# Products with the same revenue receive the same rank
# Helps identify top-performing products

# DENSE RANK - Rank customers by total revenue without skipping rank numbers.
SELECT
Customer_ID,
ROUND(SUM(Revenue),2) AS Revenue,
DENSE_RANK() OVER(
ORDER BY SUM(Revenue) DESC
) AS Customer_Rank
FROM sales
GROUP BY Customer_ID;

# ROW NUMBER - Number each purchase made by every customer
SELECT
Customer_ID,
Order_ID,
Purchased_Date,
ROW_NUMBER() OVER(
PARTITION BY Customer_ID
ORDER BY Purchased_Date
) AS Purchase_Number
FROM sales;

# LAG - Compare each month's revenue with the previous month
SELECT Month,
Monthly_Revenue,
LAG(Monthly_Revenue) OVER(ORDER BY Month) AS Previous_Month_Revenue,
Monthly_Revenue - LAG(Monthly_Revenue) OVER(ORDER BY Month) AS Revenue_Growth
FROM
(SELECT  DATE_FORMAT(Purchased_Date,'%Y-%m') AS Month,
SUM(Revenue) AS Monthly_Revenue FROM sales GROUP BY Month) AS MonthlySales;
# BUSINESS INSIGHT:
# Measures month-over-month revenue growth
# Helps evaluate the effectiveness of campaigns and seasonal trends

# LEAD - Compare current month revenue with the next month
SELECT Month, Monthly_Revenue,
LEAD(Monthly_Revenue) OVER(ORDER BY Month) AS Next_Month_Revenue
FROM
(SELECT DATE_FORMAT(Purchased_Date,'%Y-%m') AS Month, SUM(Revenue) AS Monthly_Revenue
FROM sales GROUP BY Month) AS MonthlySales;
# BUSINESS INSIGHT:
# Useful for identifying future revenue changes and planning

