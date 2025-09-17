Data Cleaning Log: Sales Data

# 1. Column Renaming and Standardization

The original column names from `sales_data_sample.csv` were not ideal for a SQL database due to spaces, inconsistent casing, and lengthy names. These were renamed to follow a consistent naming convention (lowercase with underscores) for improved readability and query efficiency.

| Original Column Name | New Column Name | Reason for Change |
| :--- | :--- | :--- |
| `ORDERNUMBER` | `order_number` | Standardized to lowercase. |
| `QUANTITYORDERED` | `quantity` | Shortened and standardized. |
| `PRICEEACH` | `unit_price` | Shortened for clarity. |
| `ORDERLINENUMBER` | `item_line_number` | Standardized and descriptive. |
| `SALES` | `sales_amount` | Standardized and descriptive. |
| `ORDERDATE` | `order_date` | Standardized to lowercase. |
| `QTR_ID` | `quarter` | Shortened for clarity. |
| `MONTH_ID` | `month` | Shortened for clarity. |
| `YEAR_ID` | `year` | Shortened for clarity. |
| `PRODUCTLINE` | `product_category` | More descriptive of the data. |
| `MSRP` | `retail_price` | More common industry term. |
| `PRODUCTCODE` | `product_code` | Standardized to lowercase. |
| `CUSTOMERNAME` | `customer_name` | Standardized to lowercase. |
| `PHONE` | `phone_number` | More descriptive. |
| `ADDRESSLINE1` | `street_address` | More descriptive. |
| `ADDRESSLINE2` | `address_line_2` | Standardized. |
| `CONTACTLASTNAME` | `contact_last_name` | Standardized to lowercase. |
| `CONTACTFIRSTNAME` | `contact_first_name` | Standardized to lowercase. |
| `DEALSIZE` | `deal_size` | Standardized to lowercase. |

# 2. Data Validation and Handling Missing Values

- **Duplicates**: The dataset was checked for duplicate rows using the `ROW_NUMBER()` window function partitioned by `order_number`, `quantity`, `unit_price`, `item_line_number`, `sales_amount`, and `order_date`. No duplicate rows were found. This validated the integrity of the data.

- **Missing Values**: Missing values in the `state` column for records outside the USA were identified and imputed with 'Not Applicable' to ensure a consistent and clean format. The `postal_code` column also had missing values, which were imputed with 'unknown'.

# 3. Data Type and Format Standardization

- **Order Date**: The `order_date` column was originally a `VARCHAR(25)` with inconsistent formatting. The column was converted to a proper `DATE` data type using `STR_TO_DATE` to enable accurate date-based queries.

- **Phone Number**: The `phone_number` column contained various non-numeric characters (e.g., parentheses, hyphens). These were removed using `REGEXP_REPLACE` to ensure a consistent, numeric-only format.

# 4. Feature Engineering

- **Contact Full Name**: The separate `contact_first_name` and `contact_last_name` columns were concatenated to create a single, more useful `contact_full_name` column. This new column simplifies future queries.

- **Discount Percentage**: A new column, `discount_percentage`, was created to derive a meaningful metric from the existing data. This was calculated using the formula `((retail_price - unit_price)/retail_price)*100`, providing insight into the discounts applied to each product.
