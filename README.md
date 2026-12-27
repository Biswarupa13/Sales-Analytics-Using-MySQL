📊 Sales Performance Analysis | MySQL 

From Raw Sales Data to Business Insights — Built with MySQL Stored Procedures


🔍 Project Overview

How can a business identify its best-performing products, understand revenue trends, and make smarter sales decisions using data?

This project explores that question through a Sales Performance Analysis system built using MySQL.

I designed a relational database and developed nine reusable Stored Procedures to automate sales reporting, analyse business performance, validate new transactions, and generate meaningful insights from sales data.

The objective was not just to write SQL queries, but to apply database concepts to realistic business scenarios and demonstrate how data can support better decision-making.

🎯 Business Objectives

The analysis focuses on answering key business questions:

How much revenue has the business generated?

Which months contribute the most to overall revenue?

Which product categories drive business performance?

Which products generate the highest revenue?

What are the purchasing patterns of individual customers?

Which cities contribute the most to sales?

How can new transactions be processed while maintaining data accuracy?

🧰 Technical Stack

Database: MySQL

Tools: MySQL Workbench

Core Technical Skills:

SQL Querying & Data Manipulation

Relational Database Design

Primary Keys & Foreign Keys

INNER JOIN

Aggregate Functions (SUM, COUNT, AVG, MAX, MIN)

GROUP BY, ORDER BY & WHERE

CASE Statements

Stored Procedures

IN and OUT Parameters

Conditional Logic and Data Validation

Transactions (COMMIT & ROLLBACK)

Exception Handling and Error Logging

🗄️ Database Architecture

Designed a relational database consisting of four tables:

Table

Business Purpose

customers

Maintains customer information

products

Stores product details, categories and prices

orders

Maintains customer purchase transactions

⚙️ Stored Procedures Implemented

The project includes nine stored procedures:

No.

Stored Procedure

Purpose

1

sp_get_total_revenue

Calculates total business revenue using an OUT parameter

2

sp_get_monthly_sales

Analyses monthly revenue for a selected year

3

sp_get_category_sales

Calculates category-wise sales performance

4

sp_get_top_products

Identifies top revenue-generating products

5

sp_get_customer_orders

Retrieves individual customer purchase history

6

sp_get_regional_sales

Analyses city-wise revenue and order count

7

sp_get_order_status

Classifies orders using CASE statements

8

sp_add_sales_order

Inserts new sales orders with validation, transactions and error handling

📈 Business Insights & Results

The following results were generated from the initial sales dataset:

KPI

Result

Total Revenue

₹4,22,500

Total Orders

20

Total Units Sold

42

Average Order Value

₹21,125

Highest Order Value

₹70,000

Key Findings

1. Category Performance

Electronics generated the highest revenue of ₹1,87,500, making it the leading product category.

2. Monthly Performance

March recorded the highest monthly revenue of ₹1,13,000.

3. Product Performance

Laptop was the highest revenue-generating product, contributing ₹1,10,000.

4. Regional Performance

Kolkata and Chennai generated ₹95,000 each, making them the highest-revenue cities in the dataset.

💼 Business Value

This project demonstrates how SQL can help businesses:

Monitor revenue and sales performance.

Identify high-performing products and categories.

Understand customer purchasing history.

Compare sales performance across locations.

Automate recurring business reports.

Improve transaction reliability through validation and error handling.

🚀 How to Run the Project

Install MySQL Server and MySQL Workbench.

Clone this repository.

Open Sales_Performance_Analysis.sql in MySQL Workbench.

Execute the SQL script.

Run the stored procedures using their respective CALL statements.

Review the generated reports and business insights.

📂 Project Structure

Sales-Analytics-Using-MySQL/
│
├── Sales_Performance_Analysis.sql
│
├── screenshots/
│   ├── 01_Database_Schema.png
│   ├── 02_Sales_Dataset.png
│   ├── 03_Stored_Procedures.png
│   ├── 04_Monthly_Sales.png
│   ├── 05_Category_Analysis.png
│   ├── 06_Top_Products.png
│   └── 07_New_Order_Processing.png
│
└── README.md
🔮 Future Scope

Integrate MySQL with Power BI to build an interactive sales dashboard.

Expand the dataset to analyse larger sales volumes.

Perform customer segmentation and sales growth analysis.

Develop additional KPIs to support business decision-making.











Author

Biswarupa13
