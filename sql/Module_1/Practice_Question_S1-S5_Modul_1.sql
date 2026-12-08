/*
------------------------------------------------------Session 1: Database & SQL Foundations------------------------------------------------------------------
Schema Inspection: Write a query to display all columns and rows from the products table.

Primary & Foreign Key Identification: In the orders table, which column is the Primary Key, and which two columns act as Foreign Keys?

Table Preview: Write a query to inspect the entire customers table.

-------------------------------------------------------Session 2: Data Retrieval (SELECT, DISTINCT, LIMIT / TOP)--------------------------------------------------------------
Targeted Column Extraction: Your manager only needs a contact sheet. Retrieve full_name, city, and email from the customers table (do not use SELECT *).

Unique Cities List: Write a query to extract a clean, duplicate-free list of all city values from the orders table.

Unique Category + City Pairs: Find all unique combinations of city and category present in the orders table.

Safe Table Preview: Preview only the first 5 rows of the orders table (using LIMIT for PostgreSQL/MySQL or TOP for SQL Server).

--------------------------------------------------------------Session 3: Filtering Rows (WHERE, Comparison & Logical Operators)--------------------------------------------------------------
High-Value Orders: Retrieve order_id, category, city, and amount for all orders where amount is strictly greater than 20000.

Excluding Cancelled Orders (!= / <>): Pull all columns from orders where status is not equal to 'Cancelled'.

Multi-Condition Filter (AND): Find all 'Electronics' orders placed in 'Delhi' that have a 'Completed' status.

Parentheses Precedence Trap (AND + OR): Retrieve order_id, city, and amount for orders placed in either 'Mumbai' OR 'Bengaluru' where amount >= 10000.

List & Range Filtering (IN & BETWEEN): Pull all orders placed in 'Delhi', 'Pune', or 'Hyderabad' between '2026-06-01' and '2026-09-30' (inclusive).

--------------------------------------------------------------Session 4: Pattern Matching (LIKE) & Handling Missing Data (NULL)--------------------------------------------------------------
Prefix Search (%): Find customer_id, full_name, and email for all customers whose full_name starts with 'Aa'.

Domain Filtering: Retrieve all customers who registered using a '@gmail.com' email address.

Fixed-Length Wildcard (_): Find all customers whose phone number starts with '98110-' followed by exactly 5 characters.

Missing Data Audit (IS NULL): Identify customer_id and full_name for customers whose city value is NULL.

Valid SMS Campaign List (IS NOT NULL): Retrieve full_name and phone for customers living in 'Delhi' whose phone number is not NULL.

Coupon Usage Check: Pull order_id, category, and amount for all completed orders where a coupon_code was applied (coupon_code IS NOT NULL).

--------------------------------------------------------------Session 5: Sorting Results (ORDER BY) & Column Aliasing (AS)--------------------------------------------------------------
Recent Orders First: Display order_id, order_date, category, and amount sorted from the newest order_date to the oldest.

Multi-Column Tie-Breaker Sort: List order_id, city, and amount from orders, sorted alphabetically by city (ASC), and within each city from highest amount to lowest (DESC).

Top-5 Leaderboard (ORDER BY + LIMIT): Find the Top 5 highest-value 'Completed' orders across the entire company.

Executive Report Aliasing (AS): Pull order_id as "Order ID", city as "Delivery City", and amount as "Gross Revenue (INR)" for all 'Furniture' orders, sorted by "Gross Revenue (INR)" highest to lowest.











*/