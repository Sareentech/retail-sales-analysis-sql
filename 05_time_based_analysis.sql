-- Project: Retail Sales Analysis
-- File: 05_time_based_analysis.sql
-- Description: Time-Based Analysis
USE retail_sales;
-- Question 20: Find total sales for each month.
SELECT MONTHNAME(Date) AS Month,
       SUM(Total_Amount) AS Total_Sales
FROM retail_sales_dataset
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);
-- Question 21: Find the month with the highest revenue.
SELECT MONTHNAME(Date) AS Month,
       SUM(Total_Amount) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY Total_Revenue DESC
LIMIT 1;
-- Question 22: Count the number of transactions in each month.
SELECT MONTHNAME(Date) AS Month,
       COUNT(Transaction_ID) AS Number_of_Transactions
FROM retail_sales_dataset
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);
-- Question 23: Find the average monthly sales.
SELECT AVG(Monthly_Sales) AS Average_Monthy_Sales FROM (SELECT MONTHNAME(Date) AS Month , AVG(Total_Amount) AS Monthly_Sales
FROM retail_sales_dataset
GROUP BY MONTH(Date),MONTHNAME(Date)) AS monthly_revenue;