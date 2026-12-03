# Retail Sales Analysis

A data analytics project using **MySQL and Power BI** to analyze retail sales performance, revenue, profit, customer behavior, product categories, and regional trends through SQL queries and an interactive dashboard.

## Project Overview

The objective of this project is to analyze retail sales data and extract meaningful business insights. SQL is used for database creation, data organization, and analysis, while Power BI is used to create an interactive dashboard for visualizing key performance indicators and sales trends.

## Tools & Technologies

- **MySQL** – Database creation, table management, joins, views, CTEs, and SQL analysis.
- **Power BI** – Dashboard creation and data visualization.
- **SQL** – Data querying, aggregation, ranking, and customer analysis.

## Database Schema

The project uses four relational tables:

| Table Name | Description |
|---|---|
| `customers` | Stores customer details such as name, city, region, and segment. |
| `orders` | Stores order information, including order date and payment method. |
| `order_items` | Stores product details associated with each order, including quantity and discount. |
| `products` | Stores product names, categories, unit prices, and unit costs. |

### Table Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.
- Foreign keys maintain relationships between the tables and ensure referential integrity.

## SQL Analysis

The project includes SQL queries for:

- Overall sales performance and headline KPIs.
- Monthly revenue trends and month-over-month growth.
- Cumulative revenue analysis.
- Category-wise revenue and profit analysis.
- Product performance and revenue ranking.
- Regional sales performance.
- Payment method analysis.
- Discount and profit margin analysis.
- Customer segmentation using RFM analysis.

### SQL Concepts Used

- SELECT, WHERE, GROUP BY, and ORDER BY
- Aggregate functions such as SUM(), AVG(), and COUNT()
- INNER JOIN and table relationships
- Views and Common Table Expressions (CTEs)
- Window functions such as RANK(), LAG(), NTILE(), and SUM() OVER()
- Subqueries and data aggregation

## Power BI Dashboard

The Power BI dashboard provides an interactive overview of retail sales performance.

### Key Performance Indicators (KPIs)

| Metric | Value |
|---|---:|
| Total Revenue | 31.25M |
| Total Profit | 12.78M |
| Total Orders | 4,990 |
| Total Customers | 713 |

### Dashboard Visualizations

- Monthly Revenue Trend
- Top 5 Products by Revenue
- Revenue by Region
- Revenue by Product Category
- Revenue by Payment Method
- Category Slicer for interactive filtering

## Key Insights

- Home & Kitchen is the highest-revenue product category.
- Electronics is the second-highest revenue-generating category.
- The West region contributes the largest share of revenue.
- The dashboard helps identify top-performing products and compare regional sales performance.
- Monthly revenue analysis helps understand changes in sales over time.

## Files Included

| File | Description |
|---|---|
| `01_database_setup.sql` | Database creation, table creation, data loading, and view creation. |
| `02_analysis_queries.sql` | SQL queries for sales and customer analysis. |
| `retail sales.pbix` | Power BI dashboard file. |
| `README.md` | Project documentation. |

## How to Run the Project

1. Install MySQL and open MySQL Workbench.
2. Execute `01_database_setup.sql` to create the database, tables, and views.
3. Execute `02_analysis_queries.sql` to perform the sales analysis.
4. Open `retail sales.pbix` using Power BI Desktop to explore the dashboard.

## Conclusion

This project demonstrates how SQL and Power BI can be used together to transform retail sales data into meaningful business insights. It provides an understanding of database management, data analysis, customer segmentation, and interactive data visualization.
