-- Project: Retail Sales Analysis
-- File: 07_sql_concepts.sql
-- Description: SQL Concepts (CASE WHEN, HAVING, ORDER BY)
USE retail_sales;
-- Create an Age Group using CASE WHEN:
-- Teen
-- Young Adult
-- Adult
-- Senior
SELECT Customer_ID,Age,
CASE 
     WHEN Age<20 THEN 'Teen'
     WHEN Age BETWEEN 20 AND 35 THEN 'Young Adult'
     WHEN Age BETWEEN 36 AND 55 THEN 'Adult'
     ELSE 'Senior'
     END AS Age_Group
     FROM retail_sales_dataset;
    --  Find total revenue for each Age Group
    SELECT Age_Group,SUM(Total_Amount) AS total_revenue
    FROM (SELECT Total_Amount,
CASE 
     WHEN Age<20 THEN 'Teen'
     WHEN Age BETWEEN 20 AND 35 THEN 'Young Adult'
     WHEN Age BETWEEN 36 AND 55 THEN 'Adult'
     ELSE 'Senior'
     END AS Age_Group
     FROM retail_sales_dataset) AS Customer_Age_Group
    GROUP BY Age_Group;
    -- Count customers in each Age Group.
SELECT Age_Group,COUNT(*) AS Total_Customers
FROM (SELECT Customer_ID,
CASE 
     WHEN Age<20 THEN 'Teen'
     WHEN Age BETWEEN 20 AND 35 THEN 'Young Adult'
     WHEN Age BETWEEN 36 AND 55 THEN 'Adult'
     ELSE 'Senior'
     END AS Age_Group
     FROM retail_sales_dataset) AS Customer_Age_Group
     GROUP BY Age_Group;
    --  Find product categories with revenue greater than ₹150,000 using HAVING.
    SELECT Product_Category , SUM(Total_Amount)AS total_revenue
    FROM retail_sales_dataset
    GROUP BY Product_Category
    HAVING total_revenue>150000;
    -- Sort product categories by revenue in descending order.
    SELECT Product_Category,SUM( Total_Amount) AS Total_revenue
    FROM retail_sales_dataset
    GROUP BY Product_Category
    ORDER BY Total_revenue DESC;
   --  Display the top 5 highest-value transactions.
   SELECT * FROM retail_sales_dataset
   ORDER BY Total_Amount DESC
   LIMIT 5;