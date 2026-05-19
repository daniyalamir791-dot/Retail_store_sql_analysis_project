select count(*) from sales ;

use sales_storedata ;

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS genuine_nulls,
    SUM(CASE WHEN customer_id = '' THEN 1 ELSE 0 END) AS empty_text_spaces,
    SUM(CASE WHEN customer_id = 0 THEN 1 ELSE 0 END) AS zero_values
FROM sales_storedata.sales;

SELECT * FROM sales_storedata.sales LIMIT 20;

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales'

SELECT * FROM sales_storedata.sales 
WHERE customer_id = '';


SELECT * FROM sales_storedata.sales 
WHERE transaction_id = ''
   OR time_of_purchase = ''
   OR status = ''
   OR quantity = ''
   OR purchase_date = ''
   OR product_name = ''
   OR product_id = ''
   OR product_category = ''
   OR price  = ''
   OR payment_mode = ''
   OR gender = ''
   OR customer_name = ''
   OR customer_id = ''
   OR customer_age  = '';	
   
   SELECT * FROM sales_storedata.sales 
WHERE transaction_id = ''  
   OR time_of_purchase IS NULL  
   OR status = ''  
   OR quantity IS NULL  
   OR purchase_date IS NULL  
   OR product_name = ''  
   OR product_id = ''  
   OR product_category = ''  
   OR price IS NULL  
   OR payment_mode = ''  
   OR gender = ''  
   OR customer_name = ''  
   OR customer_id = ''  
   OR customer_age is null ;
   
   SELECT * FROM sales_storedata.sales 
WHERE transaction_id IS NULL
   OR time_of_purchase IS NULL
   OR status IS NULL
   OR quantity IS NULL
   OR purchase_date IS NULL
   OR product_name IS NULL
   OR product_id IS NULL
   OR product_category IS NULL
   OR price IS NULL
   OR payment_mode IS NULL
   OR gender IS NULL
   OR customer_name IS NULL
   OR customer_id IS NULL
   OR customer_age IS NULL;
   
   USE sales_storedata;

SELECT 'transaction_id' AS Column_Name, COUNT(*) AS Null_Count FROM sales WHERE transaction_id IS NULL OR transaction_id = ''
UNION ALL
SELECT 'customer_id', COUNT(*) FROM sales WHERE customer_id IS NULL OR customer_id = ''
UNION ALL
SELECT 'customer_name', COUNT(*) FROM sales WHERE customer_name IS NULL OR customer_name = ''
UNION ALL
SELECT 'customer_age', COUNT(*) FROM sales WHERE customer_age IS NULL OR customer_age = ''
UNION ALL
SELECT 'gender', COUNT(*) FROM sales WHERE gender IS NULL OR gender = ''
UNION ALL
SELECT 'product_id', COUNT(*) FROM sales WHERE product_id IS NULL OR product_id = ''
UNION ALL
SELECT 'product_name', COUNT(*) FROM sales WHERE product_name IS NULL OR product_name = ''
UNION ALL
SELECT 'product_category', COUNT(*) FROM sales WHERE product_category IS NULL OR product_category = ''
UNION ALL
SELECT 'quantity', COUNT(*) FROM sales WHERE quantity IS NULL OR quantity = ''
UNION ALL
SELECT 'price', COUNT(*) FROM sales WHERE price IS NULL OR price = ''
UNION ALL
SELECT 'payment_mode', COUNT(*) FROM sales WHERE payment_mode IS NULL OR payment_mode = ''
UNION ALL
SELECT 'purchase_date', COUNT(*) FROM sales WHERE purchase_date IS NULL ;
   
   USE sales_storedata;

SELECT transaction_id, LENGTH(transaction_id) AS ID_Length
FROM sales
LIMIT 5;

USE sales_storedata;

SELECT 
    transaction_id, 
    customer_name,
    product_id, 
    LENGTH(transaction_id) AS id_char_count,
    LENGTH(customer_name) AS name_char_count
FROM sales
WHERE product_id IN ('P4524', 'P5717', 'P8212', 'P3367');

USE sales_storedata;

SELECT 
    sales.*, 
    LENGTH(transaction_id) AS id_char_count,
    LENGTH(customer_name) AS name_char_count
FROM sales
WHERE product_id IN ('P4524', 'P5717', 'P8212', 'P3367');

select * from sales where customer_name='Damini Raju' 



select distinct gender from sales 

USE sales_storedata;


SELECT 
    sales.*, 
    LENGTH(transaction_id) AS id_char_count,
    LENGTH(customer_name) AS name_char_count
FROM sales
WHERE product_id IN ('P4524', 'P5717', 'P8212', 'P3367')
ORDER BY product_id ASC; -- This forces them to sort alphabetically (P3367, P4524, P8212)


select * from sales where customer_name='Mahika Saini' ; 

update sales set gender='M' where gender='Male' 


 update sales set gender='F' where gender='Female'
 
 select payment_mode from sales 
 
 select distinct payment_mode from sales 
 
 update sales set payment_mode='Credit Card' where payment_mode='CC'


