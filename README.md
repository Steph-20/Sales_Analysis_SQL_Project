#### Sales_Analysis_SQL_Project
Overview

This project focuses on analyzing customer sales data using SQL by combining multiple datasets into a single analytical table for business insights. The analysis covers customer performance, product performance, regional sales trends, and year-on-year sales growth.

The project demonstrates practical SQL skills including:

Data cleaning and transformation
Table joins
Aggregations
Window functions
Business performance analysis
Database Schema

A new schema called analysis was created to store transformed and analytical tables.

Project Workflow
1. Customer Information Table
Created a customer information table by combining customer details with location data.

Key fields:
Customer ID
Customer Name
Marital Status
Gender
Country

2. Product Information Table
Combined product details with product category information.

Key fields:
Product Name
Category
Subcategory
Product Line
Product Cost
Maintenance Status

3. Sales Details Table
Merged sales records with customer information.

Key fields:
Order Number
Order Date
Shipping Date
Customer Details
Sales Amount
Quantity
Price

4. Final Sales Table
Created a comprehensive analytical table by joining sales and product datasets.
This table serves as the primary source for all business analysis.

Key Business Analysis Performed
1. Top Customers by Sales and Quantity

Identified the highest-performing customers based on:

Total Sales
Total Quantity Purchased
Skills Used
SUM()
GROUP BY
ORDER BY
LIMIT

2. Top Customers by Sales Region
Analyzed customer sales performance across different countries/regions.

Skills Used
Aggregation
Multi-column grouping

3. Top Selling Products
Determined the best-performing products based on:

Total Sales
Quantity Sold

4. Best Product Category
Identified the highest revenue-generating product category.

5. Year-on-Year Sales Growth Analysis
Calculated annual sales growth using SQL window functions.

Skills Used
Common Table Expressions (CTE)
LAG()
Date extraction
Sales trend analysis

SQL Concepts Demonstrated
LEFT JOIN
GROUP BY
ORDER BY
LIMIT
CTE
WINDOW FUNCTIONS
EXTRACT()
CAST()
Aggregation Functions
Tools Used
PostgreSQL
SQL
Business Insights Generated

The analysis helps answer important business questions such as:

Who are the top customers?
Which products generate the most revenue?
Which regions perform best?
Are sales improving yearly?
Which product categories drive the business most?
