USE retail_sales;
-- Question 1: Display all records from the dataset.
SELECT *
FROM retail_sales_dataset;
-- Question 2: Display only the required columns:
-- Transaction_ID, Date, Product_Category, Total_Amount
SELECT
    Transaction_ID,
    Date,
    Product_Category,
    Total_Amount
FROM retail_sales_dataset;
-- Question 3: Count the total number of transactions.
SELECT COUNT(*) AS Total_Transactions
FROM retail_sales_dataset;
-- Question 4: Display all unique product categories.
SELECT DISTINCT Product_Category
FROM retail_sales_dataset;