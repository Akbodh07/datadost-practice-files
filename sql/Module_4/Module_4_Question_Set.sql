/*
---------------------------Lesson-Wise SQL Practice Question Set (Module 4: Sessions 18–20)---------------------------
---------------------------Session 18: Dimensional Data Modeling (Fact vs. Dimension Tables, Star Schema & Grain Fan-Out)---------------------------
Weekend Star Schema Slice: Join fact_sales, dim_date, dim_products, and dim_customers to compute units_sold and total_revenue grouped by fiscal_quarter, category, and city strictly for weekend orders (d.is_weekend = 1), sorted highest revenue first.

Channel & Brand Performance Matrix: Using the Star Schema, calculate total net_revenue across acquisition_channel (from dim_customers) and brand (from dim_products) for 'Q3-FY27'.

Grain Fan-Out Trap Demonstration:

First, run a direct join between fact_orders and fact_order_items (SELECT SUM(o.order_discount) FROM fact_orders o JOIN fact_order_items i ON o.order_id = i.order_id) and observe how order_discount gets inflated due to multiple line items per order.

Next, fix it using a CTE item_totals that aggregates SUM(item_revenue) to the order_id grain first before joining back to fact_orders.

---------------------------Session 19: DDL, DML & Data Integrity Constraints---------------------------
Creating a Constrained Dimension Table: Write a CREATE TABLE statement for dim_stores with store_id (INT PRIMARY KEY), store_name (VARCHAR(100) NOT NULL), city (VARCHAR(60) NOT NULL), opening_date (DATE), and status (VARCHAR(15) DEFAULT 'Open' CHECK (status IN ('Open', 'Closed'))).

Testing Constraint Enforcement: Try inserting a row into marketing_campaigns with budget = -500 or duplicate promo_code = 'DIWALI20' to verify how SQL Server blocks dirty data at entry.

Safe Two-Step UPDATE Workflow:

Step 1: Run a SELECT on marketing_campaigns verifying active Instagram campaigns (is_active = 1 AND acquisition_channel = 'Instagram') and previewing a 15% budget increase (budget * 1.15).

Step 2: Execute the UPDATE wrapped inside BEGIN TRAN; ... COMMIT TRAN;.

Staging Table Wipe (TRUNCATE vs. DELETE): Clear all 500 rows from stg_website_clicks in milliseconds using TRUNCATE TABLE stg_website_clicks; and verify SELECT COUNT(*) FROM stg_website_clicks; returns 0.

---------------------------Session 20: Semi-Structured Data in SQL (JSON Parsing in T-SQL / SSMS)---------------------------
Checkout Revenue by City & Mobile OS (JSON_VALUE): Query app_events where event_name = 'checkout_success', extract city (JSON_VALUE(event_properties, '$.city')) and nested mobile_os (JSON_VALUE(event_properties, '$.device.os')), and compute successful_checkouts and gross_revenue (SUM(CAST(JSON_VALUE(event_properties, '$.amount') AS DECIMAL(10,2)))).

Failed Payment Root-Cause Audit: Filter app_events for event_name = 'checkout_failed' and group by error_code ($.error_code) and mobile_os ($.device.os) to rank the top payment failure causes.

High-Value Android Conversion Filter: Retrieve event_id and user_id for all 'checkout_success' events on 'Android' where the extracted numeric amount exceeds 5000.

Flattening JSON Arrays into Rows (OPENJSON in SSMS): Query raw_json_orders using CROSS APPLY OPENJSON(payload, '$.items') WITH (sku VARCHAR(20) '$.sku', qty INT '$.qty', price DECIMAL(10,2) '$.price') to compute item-level line_revenue (qty * price) across all orders.


*/