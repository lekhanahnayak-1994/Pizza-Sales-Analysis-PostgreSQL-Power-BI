CREATE TABLE PIZZA_SALES(
pizza_id INT PRIMARY KEY,
order_id INT,	
pizza_name_id VARCHAR(100),	
quantity INT,	
order_date DATE,
order_time TIME,	
unit_price NUMERIC(10,2),	
total_price	NUMERIC(10,2),	
pizza_size VARCHAR(50),	
pizza_category VARCHAR(50),	
pizza_ingredients VARCHAR(200),	
pizza_name	VARCHAR(50)	
);	

SELECT * FROM PIZZA_SALES;

-- 1) Total Revenue: The sum of the total price of all pizza oreders.
SELECT SUM(total_price) AS Total_Revenue FROM PIZZA_SALES;

-- 2) Average Order Value: The average amount spent per order, calculated by dividing the total revenue by the total number of orders.
SELECT SUM(total_price)/COUNT(DISTINCT order_id) AS AVg_order_value FROM PIZZA_SALES;

-- 3) Total Pizza's Sold: The sum of quantities of all pizza's sold.
SELECT SUM(quantity) AS total_pizza_sold FROM PIZZA_SALES;

-- 4) Total Orders: The total numbers of orders placed.
SELECT COUNT(DISTINCT order_id) AS total_orders FROM PIZZA_SALES;

-- 5) Average Pizzas Per Order: The average number of pizzas sold per order Calculated by 
--    dividing the total number of pizzas sold by the total number of orders.
SELECT CAST(CAST(SUM(quantity)AS DECIMAL(10,2))/CAST(COUNT(DISTINCT order_id)AS DECIMAL(10,2)) AS DECIMAL(10,2)) AS avg_pizza_per_order FROM PIZZA_SALES;

-- 6) Daily Trend for Total Orders:
SELECT TO_CHAR(order_date,'Day')AS order_day, COUNT(DISTINCT order_id) AS total_orders 
FROM PIZZA_SALES
GROUP BY TO_CHAR(order_date,'Day');

-- 7) Monthly Trend for Total Orders:
 SELECT TO_CHAR(order_date,'Month') AS order_manth,COUNT(DISTINCT order_id) AS total_orders
 FROM PIZZA_SALES
 GROUP BY TO_CHAR(order_date,'Month');

-- 8) Percentage of Sales by Pizza Category:
SELECT pizza_category,SUM(total_price)AS total_sales, SUM(total_price)*100/(SELECT SUM(total_price) FROM PIZZA_SALES)
AS percentage_of_sales FROM PIZZA_SALES
GROUP BY pizza_category;

-- 9) Percentage of sales by Pizza Size:
SELECT pizza_size,SUM(total_price) AS total_sales,SUM(total_price)*100/(SELECT SUM(total_price) FROM PIZZA_SALES)
AS percentage_of_sales_by_pizza_size FROM PIZZA_SALES
GROUP BY pizza_size;

-- 10) Total pizzas sold by pizzas catogory:
SELECT pizza_category, SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category;

-- 11) Top 5 Best Sellers by Revenue, Total Quantity and Total Orders:
SELECT pizza_name,SUM(total_price) AS total_revenue FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY total_revenue DESC LIMIT 5;

SELECT pizza_name,SUM(quantity)AS total_quantity FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY total_quantity DESC LIMIT 5;

SELECT pizza_name,COUNT(DISTINCT order_id) AS total_orders FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY total_orders DESC LIMIT 5;

-- 12) Bottom 5 Sellers by Revenue, Total Quantity and Total Orders:
SELECT pizza_name,SUM(total_price) AS bottom_5_Revenue FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY bottom_5_Revenue ASC LIMIT 5;

SELECT pizza_name,SUM(quantity) AS total_quantity FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY total_quantity ASC LIMIT 5;

SELECT pizza_name,COUNT(DISTINCT order_id) AS total_orders FROM PIZZA_SALES
GROUP BY pizza_name
ORDER BY total_orders ASC LIMIT 5;





 