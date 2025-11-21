-- Here I start Analysing Whole data into 3 parts-
--  Sales Performance Analysis --

--1. What is Total Revenue?
SELECT SUM (revenue) FROM sales;

--2. How many items were sold in Total?
SELECT SUM (quantity) FROM sales;

--3. How many transactions are in Total?
SELECT COUNT(*) FROM sales;

--4. What is the average order value?
SELECT ROUND(AVG(revenue),2) FROM sales;

--5. Which are the top 10 products by revenue?
SELECT product_id, SUM(revenue) AS total_revenue
FROM sales
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 10;

--6. Which are the top 10 products by quantity sold?
SELECT product_id, SUM(quantity) AS total_quantity_sold 
FROM sales
GROUP BY product_id
ORDER BY total_quantity_sold DESC
LIMIT 10;

--7. Which stores (A,B,C) performs best by revenue?
SELECT store_id,SUM(revenue) AS total_revenue FROM sales
GROUP BY store_id
ORDER BY SUM(revenue) DESC;

--8. What is monthly revenue in 2024?
SELECT calendar.year, calendar.month, SUM(sales.revenue) AS monthly_revenue
FROM sales
INNER JOIN calendar ON sales.date = calendar.date
GROUP BY calendar.year, calendar.month
ORDER BY calendar.year, calendar.month;

--9. What is daily revenue?
SELECT calendar.week, calendar.weekday, SUM(sales.revenue) AS daily_revenue
FROM sales
INNER JOIN calendar ON sales.date = calendar.date
GROUP BY calendar.week, calendar.weekday
ORDER BY calendar.week, calendar.weekday;

--10. Daily revenue + Monthly revenue by using window function
SELECT sales.date,calendar.year,calendar.month,
SUM(sales.revenue) AS daily_revenue, SUM(SUM(sales.revenue)) 
OVER (PARTITION BY calendar.year, calendar.month) AS monthly_revenue
FROM sales
JOIN calendar ON sales.date = calendar.date
GROUP BY sales.date, calendar.year,calendar.month
ORDER BY sales.date;

--11. Profitability Analysis
SELECT products.product_id,products.product_name,
SUM((products.selling_price - products.cost_price) * sales.quantity) AS total_profit
FROM products
JOIN sales ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_profit DESC;



