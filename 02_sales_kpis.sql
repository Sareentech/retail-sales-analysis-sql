-- Project: Retail Sales Analysis
-- File: 02_sales_kpis.sql
-- Description: Sales KPI Analysis
USE retail_sales;
-- Question 5: Find the total revenue.
SELECT SUM(Total_Amount) AS Total_Revenue
FROM retail_sales_dataset;
-- Question 6: Find the average order value.
SELECT AVG(Total_Amount) AS Average_Order_Value
FROM retail_sales_dataset;
-- Question 7: Find the highest sale amount.
SELECT MAX(Total_Amount) AS Highest_Sale_Amount
FROM retail_sales_dataset;
-- Question 8: Find the lowest sale amount.
SELECT MIN(Total_Amount) AS Lowest_Sale_Amount
FROM retail_sales_dataset;
-- Question 9: Find the total quantity sold.
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM retail_sales_dataset;
