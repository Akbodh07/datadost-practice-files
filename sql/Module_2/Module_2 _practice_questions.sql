/*

-----------------------------------------------------Part 2: Lesson-Wise SQL Practice Question Set (Module 2: Sessions 6–11)-----------------------------------------------------
-----------------------------------------------------Session 6: Aggregate Functions & Business KPIs (COUNT, SUM, AVG, MIN, MAX)-----------------------------------------------------
Executive KPI Snapshot: Write a single query on orders showing total_orders, unique_customers, gross_revenue, avg_order_value (rounded to 2 decimals), lowest_order, and highest_order.

COUNT(*) vs. COUNT(discount) Audit: Show total rows (COUNT(*)) vs. discounted orders (COUNT(discount)) vs. non-discounted orders (COUNT(*) - COUNT(discount)).

NULL Bias Check in AVG(): Compare AVG(discount) against AVG(COALESCE(discount, 0)) across all orders to see how NULLs distort the average.

-----------------------------------------------------Session 7: Grouping Data (GROUP BY & HAVING)-----------------------------------------------------
Category Performance Ranking: Calculate total_orders, total_revenue, and avg_order_value per category, sorted from highest revenue to lowest.

Repeat Buyers Audit (HAVING): Find all customer_ids who have placed more than 5 orders, displaying customer_id and order_count.

Combined WHERE + HAVING: Exclude 'Groceries' (WHERE), group remaining orders by city, and display only cities whose total revenue exceeds 1,500,000 (HAVING).

-----------------------------------------------------Session 8: Conditional Logic (CASE WHEN & Conditional Aggregation)-----------------------------------------------------
Order Value Bucketing: Classify every order into 'High Value' (>= 15000), 'Mid Value' (>= 3000), or 'Low Value' (< 3000), and count total orders per tier.

Pivot-Style City Revenue Report: Group orders by city and show side-by-side columns: total_orders, realized_revenue (status_code = 1), and lost_revenue (status_code = 0).

Completion Rate % per Category: Using conditional aggregation, calculate total_orders, completed_orders, and completion_rate_pct for each category.

-----------------------------------------------------Session 9: Relational Joins Part 1 (INNER JOIN & LEFT JOIN)-----------------------------------------------------
City-Wise Completed Revenue (INNER JOIN): Join orders and customers to calculate total completed revenue (status_code = 1) grouped by the customer's home city.

Inactive / Zero-Order Customers (LEFT JOIN + IS NULL): Identify all customers in customers who have placed 0 orders in orders.

Orphan / Guest Order Audit: Write a LEFT JOIN starting from orders to find all orders whose customer_id does not exist in customers (IDs 991–999).

Accidental INNER JOIN Trap Check: Display all 300 customers along with their total 'Electronics' spend (0 if they bought no Electronics)—making sure you put o.category = 'Electronics' inside the ON clause, not WHERE!

-----------------------------------------------------Session 10: Advanced Joins & Vertical Stacking (FULL OUTER, SELF JOIN, UNION)-----------------------------------------------------
Two-Sided Reconciliation (FULL OUTER JOIN): Reconcile customers and orders to return only unmatched records (either an inactive customer OR an orphan order).

Employee-Manager Directory (SELF JOIN): Display every employee's emp_name, role, and their reporting manager_name (displaying 'Top Leadership' when manager_id is NULL).

Manager Span of Control: Count how many direct reports each manager has (manager_name, direct_reports_count).

UNION ALL vs. UNION: Combine orders_q3 and orders_q4 using UNION ALL (check row count: 200) vs. UNION (check deduplicated row count: 185).

-----------------------------------------------------Session 11: Data Cleaning Functions (Strings, Dates, CAST, COALESCE, NULLIF)-----------------------------------------------------
Lead Standardization (TRIM, UPPER, REPLACE): Clean raw_leads by trimming and uppercasing raw_name and raw_city, and stripping '+91-' from raw_phone.

Email Provider Breakdown: Extract the domain after '@' from email in raw_leads and count leads per email provider (gmail.com, yahoo.com, etc.).

Monthly Order Trend (DATEFROMPARTS / FORMAT in SSMS): Roll up orders by the first day of each month (DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1)) and show monthly order count and revenue.

SLA Breach Audit (DATEDIFF): From deliveries, find all orders where DATEDIFF(DAY, order_date, delivered_date) > 4.

Safe Zero-Division (NULLIF): Query category_summary to calculate revenue / NULLIF(orders_count, 0) without crashing on 'Luxury Watches' (0 orders).






*/