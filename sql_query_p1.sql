--- DATA EXPLORATION
-- How many sales we have?
SELECT COUNT(*) AS TOTAL_SALE
FROM retail_sales

-- How many unique customers we have
SELECT COUNT(DISTINCT customer_id) AS TOTAL_SALE
FROM retail_sales

SELECT DISTINCT category
FROM retail_sales

-- Data Analysis & Business Key Problems & Answers
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05'

SELECT *
FROM retail_sales
WHERE category = 'Clothing' AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
                             AND quantiy >= 3
							 
SELECT category,
       SUM(total_sale) AS NET_SALE,
	   COUNT(*) AS TOTAL_ORDERS
FROM retail_saleS
GROUP BY 1

SELECT 
       ROUND(AVG(age), 2) AS AVG_AGE
FROM retail_sales
WHERE category = 'Beauty'

SELECT *
FROM retail_sales
WHERE total_sale > '1000'

SELECT 
         category,
		 gender,
        COUNT(*) TOTAL_TRANSACTION
FROM retail_sales
GROUP BY category, gender

SELECT * FROM
(
      SELECT
        EXTRACT(YEAR FROM sale_date) AS YEAR,
	    EXTRACT(MONTH FROM sale_date) AS MONTH,
	    AVG(total_sale) AS AVG_SALE,
	    RANK() OVER (PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) AS RANK
     FROM retail_sales
    GROUP BY 1, 2
) AS T1
WHERE RANK = 1

SELECT
       customer_id,
	   SUM(total_sale) AS TOTA_SALE
FROM retail_sales
GROUP BY 1
LIMIT 5

SELECT 
      category,
      COUNT(DISTINCT customer_id)	  
FROM retail_sales
GROUP BY category

WITH hourly_sale
AS
(
SELECT *,
       CASE 
	   WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
	   WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
	   ELSE 'Evening'
	  END AS Shift
FROM retail_sales
)
SELECT 
    Shift,
	COUNT(*) AS TOTAL_ORDERS
FROM hourly_sale
GROUP BY Shift
	   
      


