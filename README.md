# fresh_mart_analysis
Global Sales Performance Analysis
Project Overview
This project focuses on transforming raw transactional data into actionable business insights. I built a series of complex SQL queries to help a global supermarket chain understand its most loyal customers, top-performing staff, and critical sales trends.
 Technical Challenges & Solutions
Challenge: The "Group By" Limitation (Error 1055)
* Problem: While trying to find the top-selling product per month, I encountered errors regarding non-aggregated columns.
* Solution: I mastered the logic of grouping by multiple dimensions (monthname and product_name) and utilized Common Table Expressions (CTEs) to isolate monthly winners. This ensured the data remained accurate and logically sound.
Challenge: Identifying the 80/20 Pareto Segment
* Problem: Identifying which specific customers drive the majority of revenue without manually sorting thousands of rows.
* Solution: I engineered a multi-stage CTE to aggregate total spend per customer, allowing the business to identify the 11 "VIP" customers (the top 20%) responsible for the bulk of the store's success.
   Key Business Insights Derived
* Staff Optimization: Developed a Staff Leaderboard using ROW_NUMBER() and RANK() window functions. This allows management to see exactly who is driving revenue (e.g., Mary leading with 672 in sales).
* Customer Loyalty: Identified "Frequent Flyers" (customers with >3 orders) to help target loyalty marketing campaigns.
* Basket Analysis: Calculated the Average Order Value (AOV) at the product level, revealing that high-volume items like Rice 5kg are key revenue anchors.
  SQL Skills Demonstrated
* Advanced Joins: Multi-table joins (connecting staff, orders, order_items, and products).
* Window Functions: ROW_NUMBER() OVER(ORDER BY ...) for ranking.
* Common Table Expressions (CTEs): Using WITH clauses for clean, readable, and modular code.
* Data Integrity: Filtering for valid transactions (WHERE quantity > 0).
