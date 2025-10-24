-- SQL Retail Sales Analysis - P1
CREATE DATABASE sql_project_p1;
SHOW DATABASES;
USE sql_project_p1;

-- CREATE TABLE
-- DROP TABLE IF EXISTS retial_sales; (Only use when there is a existence table with the same name)
CREATE TABLE retail_sales
		(
			transactions_id INT PRIMARY KEY,
			sale_date DATE,
			sale_time TIME,
			customer_id INT,
			gender VARCHAR(15),
			age int,
			category VARCHAR(15),
			quantiy int,
			price_per_unit FLOAT,
 			cogs FLOAT,
			total_sale FLOAT
		);
SHOW TABLES FROM sql_project_p1;

SELECT * FROM retail_sales;

-- Count of total rows
SELECT COUNT(*) 
	FROM retail_sales;
    
DESCRIBE retail_sales;

-- IDENTIFY THE NULL VALUES

SELECT * FROM RETAIL_SALES
WHERE transactions_id IS NULL
	OR
    sale_date IS NULL
    OR
    sale_time IS NULL
    OR
    customer_id IS NULL
    or
    gender IS NULL
    OR
    age IS NULL
    OR
    category IS NULL
    OR
    quantiy IS NULL
    OR
    price_per_unit IS NULL
    OR
    cogs IS NULL
    or
    total_sale IS NULL;

-- Data Exploration

-- How many sales we have?
SELECT COUNT(*) AS TOTAL_SALE FROM retail_sales;

-- How many unique customer we have?
SELECT COUNT(distinct customer_id) as TOTAL_CUSTOMER FROM retail_sales;

-- Data Analysis & Business Key Problem & Solutions

-- Q.1) Write a SQL query to retrive all columns for sales made on '2022-11-05'
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Q.2) Write a SQL query to retrieve all the transactions where category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT * FROM retail_sales
WHERE 
	category = 'Clothing'
    AND
    quantiy >= 4
    AND
    date_format(sale_date, '%Y-%m') = '2022-11'
    order by transactions_id;
    
-- Q.3) Write a SQL query to calculate the total sale (total_sale) for each category
Select category, SUM(total_sale), COUNT(transactions_id) as Total_Order
from retail_sales
GROUP BY category;

-- Q.4) Write a SQL query to find the average age of customers who purchase items from the 'Beauty' category.
SELECT ROUND(AVG(age),2) as Avg_Age FROM retail_sales
WHERE category = 'Beauty';

-- Q.5) Write a SQL query to find all the transections where the total_sale is greater than 1000.
SELECT * FROM retail_sales
WHERE total_sale > 1000
ORDER BY transactions_id;

-- Q.6) Write a SQL query to find the total number of transactions (transactions_id) made by each gender in each category
SELECT category, gender, COUNT(transactions_id) as transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;

-- Q.7) Write a SQL query to calculate the aveerage sales for each month. Find the best selling month in each year. (IMP)
SELECT Year, Month, Avg_Value FROM
	(
		SELECT 
			YEAR(sale_date) AS Year, 
			MONTH(sale_date) AS Month, 
			ROUND(AVG(total_sale),2) AS Avg_Value,
			RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY ROUND(AVG(total_sale),2) DESC) as R
		FROM retail_sales
		GROUP BY Year, Month
	) AS t1
WHERE R = 1;
-- ORDER BY Year, Month;

-- Q.8) Write a SQL query to find the top 5 customer based on the highest total sales
SELECT 
	customer_id, 
    SUM(total_sale) as Total_Sale
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- Q.9) Write a SQL query to find the number of unique customers who purchased items from each category
SELECT
	category,
    COUNT(DISTINCT customer_id) AS count_uni_cust
FROM retail_sales
GROUP BY 1;

-- Q.10) Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
WITH hourly_sales
AS(
	SELECT *,
		CASE
			WHEN HOUR(sale_time)<=12 THEN 'Morining'
			WHEN HOUR(sale_time)>12 AND HOUR(sale_time)<=17 THEN 'Afternoon'
			ELSE 'Evening'
		END AS Shift
	FROM retail_sales
    )
SELECT Shift, COUNT(transactions_id) FROM hourly_sales
GROUP BY Shift
ORDER BY 2;

-- End of Project

