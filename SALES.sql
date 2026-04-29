CREATE DATABASE super_store;

USE super_store;

 DESCRIBE sale;
 
 ALTER TABLE sale
 MODIFY order_date DATE,
 MODIFY ship_date DATE;
 
 ALTER TABLE sale
 MODIFY discount DECIMAL(10,2),
 MODIFY profit DECIMAL(10,2),
 MODIFY shipping_cost DECIMAL(10,2);
 
 SELECT * FROM sale LIMIT 5;
 
 
 -- Questions File:

-- Q1: Total Sales kitni hui?

SELECT SUM(sales) AS total_sale FROM sale;


-- Q2: Top 5 highest selling products

SELECT product_id,SUM(sales) AS total_sale
FROM sale
GROUP BY product_id
ORDER BY total_sale DESC
LIMIT 5;


-- Q3: Kis region me sabse zyada profit hai?

SELECT region,SUM(profit) AS profit
FROM sale
GROUP BY region
ORDER BY profit DESC
LIMIT 1;

-- Q4: Monthly sales trend dikhao

SELECT date_format(order_date,'%Y-%M') AS month_name,SUM(sales) AS total_sale
FROM sale
GROUP BY month_name
ORDER BY STR_TO_DATE(month_name, '%Y-%M');

-- Q5: Loss wale orders (negative profit)
SELECT * FROM sale
WHERE profit<0;


-- Q6: Top customers by revenue

SELECT customer_name,SUM(sales) AS total_revenue
FROM sale
GROUP BY customer_name
ORDER BY total_revenue
LIMIT 1;

-- Q7: Category-wise performance

SELECT category,SUM(sales) AS total_sale,
				SUM(profit) AS total_profit
FROM sale
GROUP BY category;


-- Q8: Discount ka profit par impact

SELECT discount,avg(profit) AS avg_profit
FROM sale
GROUP BY discount
ORDER BY discount ASC;

-- Q9: Sabse zyada quantity kis product ki bikti hai?

SELECT product_id,SUM(quantity) AS total_qty
FROM sale
GROUP BY product_id
ORDER BY total_qty DESC;

SELECT * FROM sale;
-- Q10: Country-wise sales ranking 

SELECT country,SUM(sales) AS total_sales,
ROW_NUMBER() OVER(ORDER BY SUM(sales) DESC) AS rankk
FROM sale
GROUP BY country;

-- Q11: Running total of sales (Cumulative Sales)
SELECT order_date,SUM(sales) AS _sales,
		SUM(SUM(sales))
OVER(ORDER BY order_date) AS running_sale
FROM sale
GROUP BY order_date;

-- Q12: Profit ratio (Profit / Sales)
SELECT category,SUM(profit)/SUM(sales) AS profit_ratio
FROM sale
GROUP BY category;