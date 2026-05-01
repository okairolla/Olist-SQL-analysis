# Olist Brazilian E-commerce SQL Analysis

Analytical SQL queries on the Olist Brazilian e-commerce dataset (2016–2018), covering ~99k orders across 9 normalized tables. Built in PostgreSQL.

## Dataset
- Source: Brazilian E-Commerce Public Dataset by Olist (Kaggle)
- Link: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- 9 tables: customers, orders, order_items, order_payments, order_reviews, products, sellers, geolocation, product_category_translation
- Approximately 99,441 orders, 32,951 products, 3,095 sellers across Brazil

## Tools
- PostgreSQL 17
- pgAdmin 4

## Analyses

### 1. Revenue by Product Category
Top product categories by total revenue. Joins order_items to products to the Portuguese-to-English category translation table.

### 2. Monthly Revenue Trend
Revenue and order volume aggregated by month using DATE_TRUNC, filtered to delivered orders only.

### 3. Top 10 Sellers by Revenue
Highest-revenue sellers and the states they operate from.

### 4. Customer Cohort Segmentation
Buckets customers by repeat-purchase behavior using a CTE and CASE WHEN. Uses customer_unique_id since the dataset generates a new customer_id per order.

### 5. Top 3 Sellers per State (Window Function)
Uses RANK() OVER (PARTITION BY ...) to rank sellers within each state and return the top 3 per state.

## Key SQL Concepts Used
- INNER JOINs across multiple tables
- Aggregations with GROUP BY (COUNT, SUM, AVG)
- Common Table Expressions (CTEs)
- Window functions (RANK, PARTITION BY)
- Date functions (DATE_TRUNC)
- Conditional logic (CASE WHEN)

## Repository Structure
- sql/ — analytical SQL queries
- outputs/ — exported query results as CSV

## Next Steps
- Build a Power BI dashboard for revenue trends and customer cohort visualization
- Add RFM (Recency-Frequency-Monetary) customer segmentation
- Geographic analysis using the geolocation table

## Author
Omar Kairolla