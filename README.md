---
title: "Sales Data Analysis & Business Insights"
author: "Hanamariam Chanyalew"
date: "September 16, 2025"
---

## Purpose
This project is an end-to-end data analysis of a B2B sales dataset. The primary purpose is to transform raw sales data into actionable business insights. The analysis aims to address key business objectives, including:
* **Sales & Marketing:** Identifying top-selling product lines and high-performing countries to inform sales strategies.
* **Customer Segmentation:** Grouping customers by their purchase history for targeted marketing campaigns and the development of loyalty programs.
* **Territory Performance:** Comparing the performance of different geographical regions to evaluate growth opportunities.
* **Pricing & Seasonality:** Analyzing sales trends over time to identify peak demand periods and optimize pricing strategies.
* **Logistics:** Investigating shipping statuses to identify and quantify potential issues, such as lost sales from 'On Hold' or 'Cancelled' orders.

---

## Tools
The following tools were used to conduct this data analysis and create the final visualizations:
* **Excel**: Utilized for the initial data preparation, specifically for changing column headers to follow a standardized naming convention suitable for a relational database.
* **MySQL**: The primary tool for all data cleaning and exploratory data analysis (EDA). SQL queries were used to:
    * Perform data cleaning tasks, including handling missing values, standardizing data types, and formatting strings.
    * Engineer new features like `contact_full_name` and `discount_percentage`.
    * Conduct comprehensive EDA, including temporal analysis (month-over-month and year-over-year growth) and customer segmentation using a monetary value approach.
* **Power BI**: Employed to create an interactive and visually appealing dashboard. The dashboard includes key performance indicators (KPIs) and visualizations such as:
    * Cards showing total sales, number of products sold, and total customers.
    * A clustered column chart to display top-performing product categories.
    * A pie chart to visualize the distribution of order statuses (e.g., 'Shipped', 'On Hold', 'Cancelled').
    * A clustered bar chart to compare sales performance across different countries and territories.
    * A line chart to illustrate sales trends over time.

---

## Key Insights
The analysis of the sales data revealed several critical insights that can drive business decisions:
* **Product Performance**: The analysis identified the top-selling product categories, with a clear ranking of which product lines generate the most revenue.
* **Geographical Performance**: A detailed breakdown of sales by country and territory was conducted, highlighting the highest-performing regions for strategic focus.
* **Customer Value**: Customers were segmented into four distinct groups—'High-Value Customers,' 'Medium-Value Customers,' 'Regular Customers,' and 'Low-Value Customers'—based on their total spending. This segmentation provides a foundation for creating tailored marketing campaigns and loyalty programs.
* **Temporal Trends**: The analysis revealed significant sales trends over time, providing a clear view of month-over-month and year-over-year growth, which is crucial for forecasting and inventory management.
* **Logistics Issues**: The investigation into order statuses quantified the total value of sales lost due to logistical problems (e.g., 'On Hold' and 'Cancelled' orders), providing a clear metric for the supply chain and logistics teams to address.
* **Pricing Effectiveness**: An analysis of the `discount_percentage` column was conducted to evaluate the effectiveness of pricing strategies across different product categories.

---

## Project Structure
The repository is structured for clarity and to follow a logical data analysis workflow.
* `sales_data_sample.csv`: The original raw dataset from Kaggle.
* `B2B wholesaler cleaned dataset.csv`: The cleaned dataset exported from MySQL.
* `Data_Cleaning_Log_for_B2B_sales_dataser.md`: A detailed record of all data cleaning and transformation steps performed on the dataset.
* `Data_Dictionary.md`: A comprehensive documentation of the cleaned table schema, including column names, data types, descriptions, and example values.
* `SQL_portfolio_sales.sql`: The SQL script containing all the data cleaning, standardization, and feature engineering queries executed in MySQL.
* `SQL_portfolio_sales_EDA.sql`: The SQL script with all the exploratory data analysis queries, including customer segmentation, temporal analysis, and logistics investigation.
* `images/`: Contains the final dashboard.
    * `B2B Collectible Wholesaler Dashboard.PNG`







