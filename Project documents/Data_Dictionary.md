Data Dictionary: Cleaned Sales Data

# `sales_data_co` Table Schema

This table contains a cleaned and structured dataset of sales transactions, ready for a robust data analysis.

| Column Name | Data Type | Description | Key/Constraint | Example Value |
| :--- | :--- | :--- | :--- | :--- |
| `order_number` | `INT` | A unique identifier for a specific order. Note: This column is part of a **composite key** with `item_line_number`, as it is not unique by itself. | N/A | 10107 |
| `quantity` | `INT` | The number of units of a specific product ordered within a single line item. | N/A | 30 |
| `unit_price` | `DECIMAL(10, 2)` | The price of a single unit of the product at the time of sale. | N/A | 95.70 |
| `item_line_number` | `INT` | The sequential line number for each product within a single order. | N/A | 2 |
| `sales_amount` | `DECIMAL(10, 2)` | The total revenue generated for the specific line item (`quantity` * `unit_price`). | N/A | 2871.00 |
| `order_date` | `DATE` | The date on which the order was placed. | N/A | 2003-02-24 |
| `status` | `VARCHAR(50)` | The current fulfillment status of the order (e.g., 'Shipped', 'On Hold'). | N/A | Shipped |
| `quarter` | `INT` | The fiscal quarter of the year when the order was placed. | N/A | 1 |
| `month` | `INT` | The month of the year when the order was placed. | N/A | 2 |
| `year` | `INT` | The year in which the order was placed. | N/A | 2003 |
| `product_category` | `VARCHAR(50)` | The general category or line of the product. | N/A | Motorcycles |
| `retail_price` | `DECIMAL(10, 2)` | The manufacturer's suggested retail price for the product. | N/A | 95.00 |
| `product_code` | `VARCHAR(25)` | A unique identifier for the specific product. | N/A | S10_1678 |
| `customer_name` | `VARCHAR(255)` | The name of the customer who placed the order. | N/A | Land of Toys Inc. |
| `phone_number` | `VARCHAR(20)` | The customer's phone number, with all non-numeric characters removed. | N/A | 2125557818 |
| `street_address` | `VARCHAR(255)` | The first line of the customer's billing or shipping address. | N/A | 897 Long Airport Avenue |
| `address_line_2` | `VARCHAR(255)` | The second line of the customer's address. | N/A | N/A |
| `city` | `VARCHAR(255)` | The city of the customer's address. | N/A | NYC |
| `state` | `VARCHAR(255)` | The state or province of the customer. 'Not Applicable' for non-US customers. | N/A | NY |
| `postal_code` | `VARCHAR(20)` | The postal code of the customer's address. 'unknown' for imputed values. | N/A | 10022 |
| `country` | `VARCHAR(255)` | The country of the customer. | N/A | USA |
| `territory` | `VARCHAR(10)` | The sales territory associated with the customer's location. | N/A | NA |
| `deal_size` | `VARCHAR(10)` | A categorical classification of the sales deal's value. | N/A | Small |
| `contact_full_name` | `VARCHAR(50)` | The full name of the primary contact person for the customer. | N/A | Kwai Yu |
| `discount_percentage` | `DECIMAL(10, 2)` | The calculated discount percentage applied to the product. | N/A | 0.00 |

