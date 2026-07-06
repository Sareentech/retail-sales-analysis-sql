-- Project: Retail Sales Analysis
-- File: 06_filtering_business_questions.sql
-- Description: Filtering & Business Questions
USE retail_sales;
-- Find all transactions where the customer is Female.
SELECT * FROM retail_sales_dataset
WHERE Gender="Female";
-- Find all Electronics purchases.
SELECT * FROM retail_sales_dataset
WHERE Product_Category ="Electronics";
-- Find transactions where Total Amount is greater than ₹1000.
SELECT * FROM retail_sales_dataset
WHERE Total_Amount>1000;
-- Find customers aged between 25 and 35.
SELECT * FROM retail_sales_dataset
WHERE Age BETWEEN 25 AND 35;
-- Find transactions where Quantity is greater than 2.
SELECT * FROM retail_sales_dataset
WHERE Quantity>2;

