#Creating a database 
CREATE DATABASE retail_sales;

#confirming if data was imported correctly
SELECT COUNT(*) FROM sales;

#checking header discripture
DESCRIBE sales;
SELECT Order_Date FROM sales LIMIT 20;
SELECT DISTINCT Discount FROM sales;

#Correcting Date and Discount discription
ALTER TABLE retail_sales.sales
ADD COLUMN Order_Date_C DATE,
ADD COLUMN Discount_Per  DECIMAL (5,2);

SET SQL_SAFE_UPDATES = 0;

#updating the database 
UPDATE retail_sales.sales
SET Order_Date_C = STR_TO_DATE(TRIM(Order_Date), '%m/%d/%Y');

UPDATE retail_sales.sales
SET Discount_Per = CAST(REPLACE(TRIM(Discount), '%', '') AS DECIMAL(5,2));

SET SQL_SAFE_UPDATES = 1;

#Displayin the previous and new Date and Discount
SELECT Order_Date, Order_Date_C, Discount, Discount_Per;

SELECT COUNT(*) FROM retail_sales.sales
WHERE Order_Date_C IS NULL OR Discount_Per IS NULL;


# Query 1: Total sales overall
SELECT 
COUNT(*) AS Total_Order,
SUM(Total_Sales) AS Total_Revenue,
ROUND(AVG(Total_Sales),2) AS Avg_order_value
FROM retail_sales.sales;

#Query 2: Sales by region
SELECT 
Region, COUNT(*) AS orders,
ROUND(SUM(Total_Sales), 2) AS Revenue
FROM retail_sales.sales
GROUP BY Region
ORDER BY Revenue; 

#Query 3: Top 5 products by revenue
SELECT
Product_Name,
SUM(Quantity) AS Unit_Sold,
ROUND(SUM(Total_Sales),2) AS Revenue
FROM retail_sales.sales
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 5;

#Query 4: Sales by month
SELECT
YEAR (Order_Date_C) AS Year,
MONTH(Order_Date_C) AS Month,
ROUND(SUM(Total_Sales),2) AS Revenue
FROM retail_sales.sales
GROUP BY YEAR (Order_Date_C), MONTH(Order_Date_C)
ORDER BY Year, Month;

#Query 5: Check that Total_Sales is calculated correctly
SELECT 
COUNT(*) AS mismatched_rows
FROM retail_sales.sales
WHERE ABS(Total_Sales - (Quantity * Unit_Price * (1-Discount_Per/100))) >0.01;


SELECT Order_ID, Order_Date_C AS Order_Date, Customer_ID, Customer_Name,
       Gender, Region, City, Product_Category, Product_Name, Quantity,
       Unit_Price, Discount_Per, Payment_Method, Sales_Rep, Total_Sales
FROM retail_sales.sales;

