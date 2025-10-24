# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis 
**Database**: `sql_project_p1`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `sql_project_p1`.
- **Table Creation**: A table named `retail_sales` is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
CREATE DATABASE sql_project_p1;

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
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```sql
SELECT COUNT(*) FROM retail_sales;
SELECT COUNT(DISTINCT customer_id) FROM retail_sales;
SELECT DISTINCT category FROM retail_sales;

SELECT * FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;
```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

1. **Write a SQL query to retrive all columns for sales made on '2022-11-05'.**:
```sql
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';
```

2. **Write a SQL query to retrieve all the transactions where category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022.**:
```sql
SELECT * FROM retail_sales
WHERE 
	category = 'Clothing'
    AND
    quantiy >= 4
    AND
    date_format(sale_date, '%Y-%m') = '2022-11'
    order by transactions_id;
```

3. **Write a SQL query to calculate the total sale (total_sale) for each category.**:
```sql
Select category, SUM(total_sale), COUNT(transactions_id) AS Total_Order
FROM retail_sales
GROUP BY category;
```

4. **Write a SQL query to find the average age of customers who purchase items from the 'Beauty' category.**:
```sql
SELECT ROUND(AVG(age),2) as Avg_Age FROM retail_sales
WHERE category = 'Beauty';
```

5. **Write a SQL query to find all the transections where the total_sale is greater than 1000.**:
```sql
SELECT * FROM retail_sales
WHERE total_sale > 1000
ORDER BY transactions_id;
```

6. **Write a SQL query to find the total number of transactions (transactions_id) made by each gender in each category.**:
```sql
SELECT category, gender, COUNT(transactions_id) as transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;
```

7. **Write a SQL query to calculate the aveerage sales for each month. Find the best selling month in each year.**:
```sql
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
```

8. **Write a SQL query to find the top 5 customer based on the highest total sales.**:
```sql
SELECT 
	customer_id, 
    SUM(total_sale) as Total_Sale
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;
```

9. **Write a SQL query to find the number of unique customers who purchased items from each category.**:
```sql
SELECT
	category,
    COUNT(DISTINCT customer_id) AS count_uni_cust
FROM retail_sales
GROUP BY 1;
```

10. **Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17).**:
```sql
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
```

## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## How to Use

1. **Clone the Repository**: Clone this project repository from GitHub.
2. **Run the Queries**: Use the SQL queries provided in the `analysis_queries.sql` file to perform your analysis.
3. **Explore and Modify**: Feel free to modify the queries to explore different aspects of the dataset or answer additional business questions.

## Author - Shubdeep Nayak

This project is part of my portfolio, showcasing the SQL skills essential for data analyst roles. If you have any questions, feedback, or would like to collaborate, feel free to get in touch!

- **LinkedIn**: [Connect with me professionally](www.linkedin.com/in/shubdeep-nayak)

Thank you, and I look forward to connecting with you!
