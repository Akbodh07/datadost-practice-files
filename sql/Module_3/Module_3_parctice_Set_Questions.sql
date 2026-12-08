/*

--------------------------------------------Part 2: Lesson-Wise SQL Practice Question Set (Module 3: Sessions 12–17)--------------------------------------------
--------------------------------------------Session 12: Subqueries (Nested Analytical Logic)--------------------------------------------
Above-Average Orders (Scalar Subquery): Retrieve order_id, category, city, and amount for all completed orders whose amount exceeds the overall company Average Order Value.

Two-Stage Aggregation (Derived Table in FROM): Calculate the average total completed spend per active customer (AVG of customer-level SUM(amount)).

Dormant Customer Audit (NOT EXISTS vs. NOT IN NULL Trap): Find all customers in customers who have never placed an order in orders. Verify why WHERE customer_id NOT IN (SELECT customer_id FROM orders) returns 0 rows due to guest checkouts (customer_id IS NULL), while NOT EXISTS returns the exact 30 dormant users!

Category-Benchmark Comparison (Correlated Subquery): Find all orders whose amount equals the maximum (MAX) order amount within their own category.

--------------------------------------------Session 13: Common Table Expressions (CTEs)--------------------------------------------
Above-Average Customer Cohort: Create a CTE customer_spend computing completed_orders and total_spent per customer (status = 'Completed'), then join with customers to display full_name, city, and total_spent for customers spending above the average customer spend.

Multi-CTE City Market Segmentation Pipeline:

CTE 1 (valid_orders): Filter status = 'Completed'.

CTE 2 (city_metrics): Aggregate total_orders and city_revenue per city.

CTE 3 (city_tiers): Classify cities into 'Tier 1 Market' (>= 3,500,000) or 'Growth Market'.

Final SELECT: Show each city's market_segment, city_revenue, and revenue_share_pct.

Category Completion Funnel: Using a CTE category_totals, compute total_orders, completed_orders, and completion_rate_pct per category, ranked from highest completion rate to lowest.

--------------------------------------------Session 14: Window Functions Part 1 (ROW_NUMBER, RANK, DENSE_RANK)--------------------------------------------
Comparing Ranking Functions on Ties: Query employee_sales to display emp_name, region, quarterly_sales, alongside ROW_NUMBER(), RANK(), and DENSE_RANK() partitioned by region and ordered by quarterly_sales DESC.

Top 3 Earners Per Region (Including Ties): Wrap DENSE_RANK() in a CTE to pull the Top 3 sales performers in every region (sales_rank <= 3).

First Purchase Identification: Using orders and ROW_NUMBER() partitioned by customer_id (ORDER BY order_date ASC, order_id ASC), extract every customer's very first order.

Production Table Deduplication: Clean raw_customer_updates using a CTE + ROW_NUMBER() (PARTITION BY customer_id ORDER BY updated_at DESC, record_id DESC) so only the single latest profile record (rn = 1) remains per customer.

--------------------------------------------Session 15: Window Functions Part 2 (LAG, LEAD, Running Totals & Moving Averages)--------------------------------------------
Month-over-Month (MoM) Revenue Growth %: Query monthly_revenue using LAG(revenue, 1) and NULLIF(prev_revenue, 0) so January (0 revenue) doesn't trigger a divide-by-zero crash in February's MoM % calculation.

Customer Re-Order Velocity (LEAD): Partition orders by customer_id (ORDER BY order_date ASC) and use LEAD(order_date, 1) + DATEDIFF(DAY, order_date, next_order_date) to measure days between consecutive purchases.

Cumulative Running Total & 7-Day Rolling Average: Query daily_sales using ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW for running_total and ROWS BETWEEN 6 PRECEDING AND CURRENT ROW for rolling_7d_avg.

SKU Price Change Audit (LAG): Query price_history partitioned by product_id to return only the dates where a product's price actually changed (price != prev_price).

--------------------------------------------Session 16: Database Objects & Reporting Layers (Views, Temp Tables & Stored Procedures)--------------------------------------------
Governance View (CREATE OR ALTER VIEW): Create a View vw_completed_order_summary joining orders and customers (status = 'Completed') exposing order_id, order_date, customer_id, full_name, city, category, amount, then query total revenue by city from that View.

Session Temp Table Staging (SELECT ... INTO #temp in SSMS): Materialize high-value repeat buyers (>= 5 completed orders) into #temp_vip_buyers, index #temp_vip_buyers(customer_id), and query users with lifetime_spend > 100000.

Stored Procedure (CREATE OR ALTER PROCEDURE): Build sp_get_city_kpis @target_city VARCHAR(50) that returns total_orders, completed_revenue, and avg_order_value for any passed city parameter, and test it with EXEC sp_get_city_kpis @target_city = 'Delhi';.

--------------------------------------------Session 17: Query Execution Order & Performance Tuning (Indexes & SARGability--------------------------------------------
Logical Execution Order Fix: Fix the alias error in SELECT order_id, amount * 0.18 AS gst_amount FROM orders WHERE gst_amount > 5000; using a CTE without repeating the calculation.

SARGable Date Range Refactor & Index Seek Test:

Turn on SSMS I/O metrics: SET STATISTICS IO ON;

Run a non-SARGable query on user_events: SELECT COUNT(*) FROM user_events WHERE YEAR(created_at) = 2026 AND MONTH(created_at) = 12;

Create a composite index: CREATE INDEX idx_events_created_type ON user_events(created_at, event_type);

Rewrite the filter as a SARGable half-open range (WHERE created_at >= '2026-12-01' AND created_at < '2027-01-01') and compare logical page reads in the Messages tab!





*/