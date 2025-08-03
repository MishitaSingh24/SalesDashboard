use [Pizza DB];

select * from pizza_sales;

-- total revenue
select sum(total_price) as Total_Revenue from pizza_sales;

-- average order value
select sum(total_price)/count(distinct order_id) as Avg_Order_Value from pizza_sales;

-- total pizza sold
select sum(quantity) as Total_pizza_sold from pizza_sales;

-- total orders
select count(distinct order_id) as Total_Orders from pizza_sales;

-- average pizza order
select CAST((select sum(quantity) from pizza_sales) *1.0 /(select count(distinct order_id) from pizza_sales) AS DECIMAL(10,2)) as Average_Pizzas_per_order;

-- Daily trend for total orders
select DATENAME(DW, order_date) as order_day,  COUNT(DISTINCT order_id) as Total_Orders from pizza_sales
GROUP BY DATENAME(DW, order_date);

-- Hourly trend for total orders
select DATEPART(HOUR, order_time) as order_hours,  COUNT(DISTINCT order_id) as Total_Orders from pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time);

-- Percentage of sales by pizza category
SELECT pizza_category, sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as PCT from pizza_sales
GROUP BY pizza_category;

-- Percentage of sales by pizza size
SELECT pizza_size, sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as PCT from pizza_sales
GROUP BY pizza_size;

-- Total pizzas sold by pizza category
SELECT pizza_category, sum(quantity) as Category_sales from pizza_sales 
GROUP BY pizza_category;

-- Top 5 best sellers by total pizzas sold
SELECT TOP 5 pizza_name, sum(quantity) as Best_sellers from pizza_sales 
GROUP BY pizza_name
ORDER BY sum(quantity) DESC;

-- Bottom 5 worst sellers by total pizzas sold
SELECT TOP 5 pizza_name, sum(quantity) as Worst_sellers from pizza_sales 
GROUP BY pizza_name
ORDER BY sum(quantity) ASC;