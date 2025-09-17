USE transaction_data;

CREATE TABLE sales_data_co (
             order_number int,
             quantity INT,
             unit_price DECIMAL(10, 2),
             item_line_number INT,
             sales_amount DECIMAL(10, 2),
             order_date VARCHAR(25),
             status VARCHAR(50),
             quarter INT,
			 month INT,
             year INT,
             product_category VARCHAR(50),
             retail_price DECIMAL(10, 2),
             product_code VARCHAR(25),
             customer_name VARCHAR(255),
             phone_number VARCHAR(50),
             street_address VARCHAR(255),
             address_line_2 VARCHAR(255),
             city VARCHAR(255),
             state VARCHAR(255),
             postal_code VARCHAR(20),
             country VARCHAR(255),
			 territory VARCHAR(10),
             contact_last_name VARCHAR(255),
             contact_first_name VARCHAR(255),
             deal_size VARCHAR(10)
             );

SHOW VARIABLES LIKE 'secure_file_priv';
             
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales_data_co.csv'
INTO TABLE sales_data_co
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT *
FROM transaction_data.sales_data_co;  /* for checking the correct data is uploaded */


-- Data wrangling
-- 0 before all create a copy of the orginal file for safety
-- 1 Data cleaning
-- 1.1 remove duplicates
-- 1.2 handle missing values (null or blank)
-- 2 formating (standardize strings (check typo errors, spelling, any uncessary special characters), standardize integer (data types and numbers) check for any incocnsistency
-- 3 remove any irrelevant columns 

-- 0 staging creating a copy of the original file

CREATE TABLE sales_data
LIKE sales_data_co;

SELECT *
FROM transaction_data.sales_data;

INSERT sales_data
SELECT *
FROM transaction_data.sales_data_co;

-- 1 Data Cleaning
-- 1.1 remove duplicates
-- since the dataset doesn't have a unique identifier column unique for each row, we need to use a window function to check the duplicates

SELECT *,
	  ROW_NUMBER() OVER (PARTITION BY order_number, quantity, unit_price, item_line_number, sales_amount, order_date) AS row_num
FROM transaction_data.sales_data;

WITH duplicates_cte AS 
( 
SELECT *,
	  ROW_NUMBER() OVER (PARTITION BY order_number, quantity, unit_price, 
      item_line_number, sales_amount, order_date, status, quarter, 'month', 'year', product_category, retail_price) AS row_num
FROM transaction_data.sales_data
)
SELECT *
FROM duplicates_cte
WHERE row_num > 1;

-- no duplicates found as a result there won't be any updating deleting or altering the table
-- since I have found that the dataset is mostly clean from duplicates from this point on the tasks I am about to do are Data Validation, 
-- and other data wrangling tasks like standardizing strings and data types as well as number. 
-- In addition validating the cleanness of the dataset so I am still gone follow the steps I outlined above to do this
-- 1.2 handle missing values (null or blank)


SELECT * 
FROM transaction_data.sales_data
WHERE country = 'USA'
AND state = ''; 
-- to check the missing values in the column state are 
-- because other countries doesn't have a state system not because the information wasn't provided

SELECT *
FROM transaction_data.sales_data
WHERE country != 'USA'
AND state = '';

SELECT DISTINCT (customer_name)
FROM transaction_data.sales_data
WHERE postal_code = ''
 ;
 
SELECT *
FROM transaction_data.sales_data
WHERE customer_name = 'Corporate Gift Ideas Co.';


SELECT *
FROM transaction_data.sales_data
WHERE customer_name = 'Mini Wheels Co.';


SELECT *
FROM transaction_data.sales_data
WHERE customer_name LIKE 'Men%R%US Retailers, Ltd%';  -- I am using Like operator to find the customer name since 'Men \'R\' US Retailers, Ltd.', "Men 'R' US Retailers, Ltd" didn't work

SELECT *
FROM transaction_data.sales_data
WHERE postal_code IS NULL
OR postal_code = ''
;


-- Imputation of missing values 

UPDATE transaction_data.sales_data
SET postal_code = 'unknown'
WHERE postal_code = ''
; 

SELECT *
FROM transaction_data.sales_data
WHERE TRIM(state) = ''
;

UPDATE transaction_data.sales_data
SET state = 'Not Applicable'
WHERE country != 'USA'
;

-- 2 standardizing the data
-- 2.1 standardize data type
-- column order_date holds date data type, but not according to MySQL standard

ALTER TABLE transaction_data.sales_data
MODIFY COLUMN order_date DATE
;


UPDATE  transaction_data.sales_data
SET order_date = STR_TO_DATE(order_date, '%m/%d/%Y') 
;


-- standardidize number, to be exact phone_number 

ALTER TABLE transaction_data.sales_data
MODIFY COLUMN phone_number VARCHAR(20)
;


UPDATE transaction_data.sales_data
SET phone_number = REGEXP_REPLACE (phone_number, '[^0-9]', '')
;



-- 2.2 standardize strings

 SELECT DISTINCT(status)
 FROM transaction_data.sales_data;

SELECT DISTINCT(product_category)
 FROM transaction_data.sales_data;
 
SELECT DISTINCT(city)
 FROM transaction_data.sales_data;
 
 SELECT DISTINCT(state)
 FROM transaction_data.sales_data;
 
 SELECT DISTINCT(country)
 FROM transaction_data.sales_data;

 SELECT TRIM(`year`)
 FROM transaction_data.sales_data;
 
 
 -- feature engineering
 
 ALTER TABLE transaction_data.sales_data
 ADD COLUMN contact_full_name VARCHAR(50)
 ;
 
 UPDATE transaction_data.sales_data
 SET contact_full_name = CONCAT(TRIM(contact_first_name), ' ', TRIM(contact_last_name))
 ;
 
 ALTER TABLE transaction_data.sales_data
 ADD COLUMN discount_percentage DECIMAL(10, 2)
 ;
 
 UPDATE transaction_data.sales_data
 SET discount_percentage = ((retail_price - unit_price)/retail_price)*100;
 
 SELECT *
 FROM transaction_data.sales_data;
