# E-Commerce Sales & Customer Analytics Using SQL

## Project overview
This portfolio project uses a fictional e-commerce dataset to analyse sales, customers, orders and product performance using MySQL 8.0.

## Business questions
- What is the delivered-order revenue?
- Which categories and products generate the most revenue?
- Which customers contribute the most revenue?
- Which customers have never ordered?
- What are monthly and quarterly revenue trends?
- What is the average delivered order value?
- How can customers be segmented by revenue?

## Database schema
- `Customers`: customer information
- `Products`: product catalogue and prices
- `Orders`: order dates and status
- `Order_Items`: products and quantities within each order

Relationship:
Customers (1) -> Orders (many) -> Order_Items (many) <- Products (1)

## SQL skills demonstrated
DDL, DML, primary keys, foreign keys, constraints, joins, aggregates, GROUP BY, HAVING, subqueries, CTEs, views, CASE, window functions (`DENSE_RANK`, `LAG`), date functions and NULL handling.

## How to run
1. Install MySQL 8.0 and open MySQL Workbench.
2. Open `ecommerce_sales_analysis.sql`.
3. Execute the script in order.
4. Refresh the Schemas panel and inspect the tables.
5. Run the analysis queries at the bottom of the script.

## Dataset note
All names, emails and transactions in this project are fictional and created for practice. The project is not based on real customer data.

## Repository structure
- `ecommerce_sales_analysis.sql`: schema, sample data and 25 analysis queries
- `README.md`: project description and instructions

## Portfolio description
Designed a relational database for a fictional e-commerce business and used SQL to analyse revenue, customer purchasing behaviour, product performance, order trends and customer segments. Demonstrated joins, aggregate functions, nested queries, CTEs, views and window functions.
