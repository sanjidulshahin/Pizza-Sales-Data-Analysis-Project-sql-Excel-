-- full table view
USE [Pizza Database];
SELECT * FROM pizza_sales;

-- Total Revenue
SELECT sum(total_price) AS Total_Revenue 
FROM pizza_sales;


-- Average order value
SELECT SUM(total_price)/COUNT(DISTINCT order_id) AS Average_Order_Value
FROM pizza_sales;

--Total pizza sold
SELECT SUM(quantity) AS Total_Pizza_Sold FROM pizza_sales;

-- Total number of order
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;

--Average pizza per order
SELECT CAST((SUM(quantity) * 1.0 / COUNT(DISTINCT order_id)) AS DECIMAL(10,2)) 
FROM pizza_sales;

-- TOTAL ORDERS BY ORDER DAY (DAILY TREND)
SELECT DATENAME(DW,order_date)AS Order_day,COUNT(DISTINCT order_id)
AS Total_orders FROM pizza_sales
GROUP BY DATENAME(DW,order_date);


-- TOTAL ORDERS BY HOURS( HOURLY TREND)
SELECT DATEPART(HOUR,order_time)AS order_hours,
COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR,order_time)
ORDER BY DATEPART(HOUR,order_time);

-- Percentage of sales by Pizza Category

SELECT pizza_category,SUM(total_price) AS Total_Sales,
SUM(total_price)*100/(SELECT SUM(total_price)
FROM pizza_sales ) AS PCT
FROM pizza_sales 

GROUP BY pizza_category;

-- Percentage of sales by Pizza Size (QUARTER WISE)
SELECT pizza_size,CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales,
CAST(SUM(total_price)*100/(SELECT SUM(total_price)
FROM pizza_sales WHERE DATEPART(quarter,order_date)=1) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales 
WHERE DATEPART(quarter,order_date)=1
GROUP BY pizza_size
ORDER BY PCT DESC;

-- Pizzas Sold by pizza category
SELECT pizza_category,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_category;

-- Top 5 best sellers by pizza sold

SELECT TOP 5 pizza_name,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) DESC;

-- (Bottom) 5 worst sellers by pizza sold

SELECT TOP 5 pizza_name,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_name
ORDER BY SUM(quantity);