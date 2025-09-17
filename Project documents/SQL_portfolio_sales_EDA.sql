-- EXPLARATORY DATA ANALYSIS (EDA)alter

SELECT *
FROM transaction_data.sales_data;

SELECT product_category,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY product_category
ORDER BY SUM(sales_amount) DESC
;


SELECT country,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY country
ORDER BY SUM(sales_amount) DESC
;

SELECT territory,
       country,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
WHERE territory = 'EMEA'
GROUP BY territory, country
ORDER BY SUM(sales_amount) DESC
;

SELECT territory,
       country,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
WHERE territory != 'EMEA'
GROUP BY territory, country
ORDER BY SUM(sales_amount) DESC
;


-- EDA on shipping status 

SELECT country,
	   status,
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY country, status, customer_name
ORDER BY SUM(sales_amount) ASC
;


SELECT 
      logistics_status.customer_name,
      logistics_status.total_sales_amount
FROM 
(
SELECT country,
	   status,
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
WHERE status != 'Shipped'
AND status != 'Resolved'
GROUP BY country, status, customer_name
ORDER BY SUM(sales_amount) desc
) AS logistics_status
WHERE total_sales_amount <= 30000
ORDER BY total_sales_amount ASC
;

SELECT  status,
        deal_size,
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
WHERE status = 'On Hold'
OR status = 'Cancelled'
GROUP BY status, deal_size, customer_name
ORDER BY SUM(sales_amount) ASC
;
-- Thus deal size and shipping status doesn't correlate
SELECT  status,
        deal_size,
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY status, deal_size, customer_name
ORDER BY SUM(sales_amount) DESC
;


-- customer segementation using the RFM (recency, freqency, and monetary) method 

SELECT 
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY customer_name
ORDER BY SUM(sales_amount) DESC
LIMIT 10
;


SELECT country,
       customer_name,
       SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY country, customer_name
ORDER BY SUM(sales_amount) DESC
LIMIT 10
;


SELECT
     customer_name,
     DATEDIFF(NOW(), MAX(order_date)) AS recency,
     COUNT(DISTINCT customer_name) AS frequency,
     SUM(sales_amount) AS monetory
FROM transaction_data.sales_data
GROUP BY customer_name
ORDER BY SUM(sales_amount) DESC
;


SELECT
     customer_name,
     DATEDIFF(NOW(), MAX(order_date)) AS recency,
     COUNT(DISTINCT customer_name) AS frequency,
     SUM(sales_amount) AS monetory
FROM transaction_data.sales_data
GROUP BY customer_name
HAVING COUNT(DISTINCT customer_name) > 1
ORDER BY SUM(sales_amount) DESC
;


-- since the frequency customers bought the products is one for all customers
-- I can't use the RFM method to segement customers
-- instead I am going to use monetary_value based customer segementation

WITH customer_spending AS
(
SELECT 
     customer_name,
     SUM(sales_amount) AS total_sales
FROM transaction_data.sales_data
GROUP BY customer_name
), monetary_customer_segment AS
(
SELECT 
       customer_name,
       total_sales,
       NTILE(4) OVER (ORDER BY total_sales DESC) AS customer_group
FROM customer_spending
)
SELECT
     customer_name,
     total_sales,
     CASE WHEN customer_group = 1 THEN 'High-Value Customers'
          WHEN customer_group = 2 THEN 'Medium-Value Customers'
          WHEN customer_group = 3 THEN 'Regular Customers'
          ELSE 'Low-Value Customers'
	END AS customer_segment
FROM monetary_customer_segment
ORDER BY total_sales DESC
;

CREATE VIEW customer_segment_view AS
WITH customer_spending AS
(
SELECT 
     customer_name,
     SUM(sales_amount) AS total_sales
FROM transaction_data.sales_data
GROUP BY customer_name
), monetary_customer_segment AS
(
SELECT 
       customer_name,
       total_sales,
       NTILE(4) OVER (ORDER BY total_sales DESC) AS customer_group
FROM customer_spending
)
SELECT
     customer_name,
     total_sales,
     CASE WHEN customer_group = 1 THEN 'High-Value Customers'
          WHEN customer_group = 2 THEN 'Medium-Value Customers'
          WHEN customer_group = 3 THEN 'Regular Customers'
          ELSE 'Low-Value Customers'
	END AS customer_segment
FROM monetary_customer_segment
ORDER BY total_sales DESC
;



-- operational and supply chain analysis

SELECT 
      country,
      product_category,
      status,
      COUNT(order_number) as logistics_problem_orders,
      SUM(sales_amount) AS total_sales
FROM transaction_data.sales_data
WHERE status IN ('On Hold', 'Cancelled')
GROUP BY country, product_category, status
ORDER BY status, total_sales DESC
;

SELECT 
      SUM(sales_amount) AS total_sales
FROM transaction_data.sales_data
WHERE status IN ('On Hold', 'Cancelled')
ORDER BY total_sales DESC
;


-- Thus the wholesaler company is loosing this much amount of money because of logitics problems

-- pricing analysis
-- effectivness of discount

SELECT 
      product_category,
	  AVG(discount_percentage) AS average_discount_percentage,
      SUM(sales_amount) AS total_sales
FROM transaction_data.sales_data
GROUP BY product_category
ORDER BY total_sales DESC
;

SELECT 
      product_category,
      COUNT(order_number) AS products_with_negative_discount
FROM transaction_data.sales_data
WHERE retail_price < unit_price
GROUP BY product_category
ORDER BY COUNT(order_number) DESC
;


-- sales trends over time using temporal analsyis
-- month-over-month or year-over-year analysis

SELECT 
      `year`,
      `month`,
      SUM(sales_amount) AS total_sales_amount
FROM transaction_data.sales_data
GROUP BY `year`, `month`
ORDER BY SUM(sales_amount) DESC
;

-- month-over-month growth

WITH monthly_sales AS
(
SELECT
      `year`,
      `month`,
      SUM(sales_amount) AS monthly_total_sales
FROM transaction_data.sales_data
GROUP BY `year`, `month`
)
SELECT 
      `year`,
      `month`,
      monthly_total_sales,
      LAG(monthly_total_sales, 1) OVER(ORDER BY `year`, `month`) AS previous_month_sales,
      (monthly_total_sales - LAG(monthly_total_sales, 1) 
      OVER(ORDER BY `year`, `month`)) / LAG(monthly_total_sales, 1) OVER(ORDER BY `year`, `month`) 
      * 100 AS month_over_month_growth_percentage
      
FROM monthly_sales
ORDER BY `year`, `month`
;


-- year-over-year growth

WITH monthly_sales AS
(
SELECT
      `year`,
      `month`,
      SUM(sales_amount) AS monthly_total_sales
FROM transaction_data.sales_data
GROUP BY `year`, `month`
)
SELECT 
      `year`,
      `month`,
      monthly_total_sales,
      LAG(monthly_total_sales, 1) OVER(PARTITION BY `month` ORDER BY `year`) AS prior_year_sales,
      (monthly_total_sales - LAG(monthly_total_sales, 1) 
      OVER(PARTITION BY `month` ORDER BY `year`)) / LAG(monthly_total_sales, 1) OVER(PARTITION BY `month` ORDER BY `year`) 
      * 100 AS year_over_year_growth_percentage
      
FROM monthly_sales
ORDER BY `year`, `month`
;