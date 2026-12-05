# MySQL-Module-End-Assignment-2-E-Commerce-Customer-Churn-Analysis
# Module End Assignment 2 – E-Commerce Customer Churn Analysis

## Problem Description

The objective was to clean, transform, and analyse an e-commerce customer dataset using MySQL to understand customer churn, complaints, payment preferences, purchase behaviour, and returns.

## Tools Used

- **MySQL**
- **MySQL Workbench 8.0 CE**

## Work Completed

- Imported the provided **5,630 customer records** into the **ecomm** database.
- Filled missing values using rounded means for WarehouseToHome, HourSpendOnApp, OrderAmountHikeFromlastYear, and DaySinceLastOrder.
- Used modes to fill missing values in Tenure, CouponUsed, and OrderCount.
- Removed records with warehouse-to-home distances greater than **100 km**.
- Standardized inconsistent login device, order category, and payment mode names.
- Renamed columns, created **ComplaintReceived** and **ChurnStatus**, and removed the original **Complain** and **Churn** columns.
- Completed **17 analysis queries** covering customer counts, tenure, cashback, complaints, coupons, satisfaction, orders, and distance categories.
- Created the **customer_returns** table, inserted **8 return records**, and joined it with customer details.

## SQL Commands and Methods Used

- **AVG and ROUND:** calculated rounded means for missing-value replacement.
- **GROUP BY, COUNT, ORDER BY, and LIMIT:** identified the most frequently occurring values for mode imputation.
- **UPDATE:** filled missing values and standardized inconsistent data.
- **DELETE:** removed the specified distance outliers.
- **ALTER TABLE:** renamed, added, and dropped columns.
- **CASE:** created complaint labels, churn statuses, and distance categories.
- **WHERE, AND, IS NULL, and DISTINCT:** filtered records, identified missing values, and retrieved unique values.
- **COUNT, SUM, AVG, and MAX:** calculated customer counts, totals, averages, and maximum values.
- **GROUP BY and HAVING:** grouped records and filtered groups using aggregate conditions.
- **ORDER BY and LIMIT:** sorted results and selected the highest-ranking categories.
- **Subqueries:** compared customer records with the overall average order count and maximum satisfaction score.
- **CREATE TABLE and INSERT:** created and populated the returns table.
- **INNER JOIN:** combined return records with details of churned customers who had complained.


The query requiring an average tenure of exactly **10 months** returned no matching payment modes.
