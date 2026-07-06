-- Project: Retail Sales Analysis
-- File: 04_product_analysis.sql
-- Description: Product Analysis
USE retail_sales;
-- Question 15: Find total revenue by product category.
SELECT Product_Category,
       SUM(Total_Amount) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;
-- Question 16: Find the total quantity sold by each product category.
SELECT Product_Category,
       SUM(Quantity) AS Total_Quantity
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Quantity DESC;
-- Question 17: Find the average order value by product category.
SELECT Product_Category,
       AVG(Total_Amount) AS Average_Order_Value
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Average_Order_Value DESC;
-- Question 18: Find the highest revenue-generating product category.
SELECT Product_Category,
       SUM(Total_Amount) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Revenue DESC
LIMIT 1;
-- Question 19: Find the category with the highest quantity sold.
SELECT Product_Category,
       SUM(Quantity) AS Total_Quantity
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Quantity DESC
LIMIT 1;
