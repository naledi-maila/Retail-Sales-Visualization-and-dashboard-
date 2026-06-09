-- Databricks notebook source
SELECT * FROM `insurance`.`retention`.`retail_sales_dataset_csv`
--Selecting all the tables that in the data

LIMIT 15;

SELECT COUNT(DISTINCT 'Customer ID') AS unique_customers, -- counting differenct customers in the table 
       Date,
       YEAR(Date) AS trans_year, -- Extract the year from the date column

       MONTH(Date) AS trans_Month, -- Extract the month from the date column
       MONTHNAME(Date) AS trans_month_name,  -- Extract the month name from the date column

       DAY(Date) AS trans_day,-- Extracts the day from the date column 
       DAYNAME(Date) AS trans_day_name, -- Extract the day name from the date column
        SUM(`Total Amount`) AS revenue, -- Calculate the total revenue

 `Product Category`
 FROM `insurance`.`retention`.`retail_sales_dataset_csv`
GROUP BY ALL; --Grouping data based on all the columns that are not aggregated in my select Statements

