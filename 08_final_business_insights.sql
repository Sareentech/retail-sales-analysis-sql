-- Project: Retail Sales Analysis
-- File: 08_final_business_insights.sql
-- Description: Final Business Insights
USE retail_sales;
-- Which product category generated the highest revenue?
SELECT Product_Category,SUM(Total_Amount) AS revenue
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY revenue DESC
LIMIT 1;
-- Which gender contributed the most revenue?
SELECT Gender,SUM(Total_Amount) AS revenue
FROM retail_sales_dataset
GROUP BY Gender
ORDER BY revenue DESC
LIMIT 1;
-- Which month recorded the highest sales?
SELECT SUM(Total_Amount) AS Total_Sales,MONTHNAME(Date)
FROM retail_sales_dataset
GROUP BY MONTHNAME(Date),MONTHNAME(Date)
ORDER BY Total_Sales DESC
LIMIT 1;
-- Which age group generated the highest revenue?
SELECT
    Age_Group,
    SUM(Total_Amount) AS Total_Revenue
FROM
(
    SELECT
        Total_Amount,
        CASE
            WHEN Age < 20 THEN 'Teen'
            WHEN Age BETWEEN 20 AND 35 THEN 'Young Adult'
            WHEN Age BETWEEN 36 AND 55 THEN 'Adult'
            ELSE 'Senior'
        END AS Age_Group
    FROM retail_sales_dataset
) AS Customer_Age_Group
GROUP BY Age_Group
ORDER BY Total_Revenue DESC
LIMIT 1;
-- Which customer spent the most overall?
    SELECT Customer_ID,SUM(Total_Amount) Total_Spending
    FROM retail_sales_dataset
    GROUP BY Customer_ID
    ORDER BY Total_Spending DESC
    LIMIT 1;
 




