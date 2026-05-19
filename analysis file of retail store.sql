
--data analytics --

--What are the top 5 most selling products by quantity? 


use sales_storedata

select 
    product_name,
    sum(quantity) as total_quantity_sold
from sales
where status = 'delivered'
group by product_name
order by total_quantity_sold desc
limit 5;

-- we don't know which products are more in demand.

-- Business Impact:
-- helps to prioritize stocks and boost sales targeted promotions.

-- Question 2 which products are fequenctly cancelled ?

select product_name,count(*) as total_cancelled from sales where status='cancelled' group by product_name order by total_cancelled desc limit 5  

-- Business Problem: Frequently cancelled products affect revenue and customer trust.					
-- Business Impact: Identifies products that need 
	
-- 3.  Business Question: What time of the day has the highest number of purchases?
				
  select * from sales   
  
  SELECT
    CASE
        WHEN HOUR(Time_of_Purchase) BETWEEN 0 AND 5 THEN 'Night'
        WHEN HOUR(Time_of_Purchase) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(Time_of_Purchase) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN HOUR(Time_of_Purchase) BETWEEN 18 AND 23 THEN 'Evening'
    END AS Time_of_Day,

    COUNT(*) AS Total_Orders

FROM Sales

GROUP BY
    CASE
        WHEN HOUR(Time_of_Purchase) BETWEEN 0 AND 5 THEN 'Night'
        WHEN HOUR(Time_of_Purchase) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(Time_of_Purchase) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN HOUR(Time_of_Purchase) BETWEEN 18 AND 23 THEN 'Evening'
    END

ORDER BY Total_Orders DESC;

-- Business Problem: Need to identify peak hours for store operations.
-- Business Impact: Optimizes staff availability, server loads, and stock replenishment planning.

-- 4. Business Question: Who are the top 5 highest spending customers?

SELECT
Customer_Name,
CONCAT('Rs. ', FORMAT(SUM(Price * Quantity), 2)) AS Total_Spend
FROM Sales
GROUP BY Customer_Name
ORDER BY SUM(Price * Quantity) DESC
LIMIT 5;

-- Business Problem: Identify VIP customers.
-- Business Impact: Helps in providing personalized offers, loyalty rewards, and retention strategies.

-- 5.Business Question: Which product category generates the highest revenue?

use sales_storedata 

SELECT 
    product_category,
    CONCAT('Rs. ', FORMAT(SUM(quantity * price), 2)) AS revenue
FROM sales
GROUP BY product_category
ORDER BY SUM(quantity * price) DESC;

-- Business Problem: Unknown high-revenue product categories.
-- Business Impact: Helps define product strategy, improve supply chain, and tailor promotions.

-- 6. Business Question: What is the return and cancellation rate per category?

SELECT
    product_category,
    CONCAT(
        ROUND(
            COUNT(CASE 
                WHEN status = 'returned' THEN 1 
                ELSE NULL 
            END) * 100.0 / COUNT(*),
        3),
        ' %'
    ) AS returned_percent
FROM sales
GROUP BY product_category
ORDER BY returned_percent DESC;


SELECT
    product_category,
    CONCAT(
        ROUND(
            COUNT(CASE 
                WHEN status = 'Cancelled' THEN 1 
                ELSE NULL 
            END) * 100.0 / COUNT(*),
        3),
        ' %'
    ) AS cancelled_percent
FROM sales
GROUP BY product_category
ORDER BY cancelled_percent DESC;

-- Business Problem: Need to monitor dissatisfaction trends per category.
-- Business Impact: Helps reduce returns by improving product descriptions and fixing logistics/product quality issues.

-- Business Question: What is the most preferred payment mode?

select payment_mode,count(payment_mode) as total_count from sales group by payment_mode order by total_count desc

-- Business Problem: Need to understand customer payment behavior.
-- Business Impact: Streamlines the preferred payment process and ensures network reliability for that method.

-- Business Question: How does the age group affect business behavior?

SELECT
    CASE
        WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
        WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
        WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
        ELSE '51+'
    END AS customer_age_group,
    
    CONCAT('Rs. ', FORMAT(SUM(price * quantity), 2)) AS total_purchase

FROM sales

GROUP BY
    CASE
        WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
        WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
        WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
        ELSE '51+'
    END

ORDER BY SUM(price * quantity) DESC;
-- Business Problem: Identify customer demographics.
-- Business Impact: Allows for targeted marketing campaigns for specific age groups.

-- Business Question: What is the monthly sales trend?

use sales_storedata 

SELECT
    YEAR(purchase_date) AS years,
    MONTH(purchase_date) AS months,
    CONCAT('Rs. ', FORMAT(SUM(price * quantity), 2)) AS total_sales,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY
    YEAR(purchase_date),
    MONTH(purchase_date)
ORDER BY
    years,
    months ;
    

-- Business Problem: Sales fluctuations were going unnoticed.
-- Business Impact: Enables better inventory planning and staffing during high-sales months.

-- Business Question: Are certain genders buying more specific product categories?

SELECT
    gender,
    product_category,
    COUNT(product_category) AS total_purchases
FROM sales
GROUP BY
    gender,
    product_category
ORDER BY
    gender DESC;
    
    
    SELECT
    product_category,

    COUNT(CASE 
        WHEN gender = 'M' THEN 1 
    END) AS Male,

    COUNT(CASE 
        WHEN gender = 'F' THEN 1 
    END) AS Female

FROM sales

GROUP BY product_category

ORDER BY product_category;

-- Business Problem: Need to understand gender-based purchasing preferences.
-- Business Impact: Allows for gender-focused, personalized advertising and promotional campaigns.