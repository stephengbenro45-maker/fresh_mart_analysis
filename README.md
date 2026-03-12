
 🛒 Fresh Mart Global Sales Analysis

  Project Overview
This project transforms raw transactional data into actionable business intelligence. I developed a suite of SQL queries to analyze customer loyalty, staff performance, and seasonal sales trends for a global supermarket chain.

---

Technical Challenges & Solutions

1. The "Group By" Hurdle 
Challenge: Encountered aggregation errors when trying to isolate the top-selling product per month.
Solution: Refined the logic by grouping across multiple dimensions (monthname and product_name) and using CTEs to ensure data integrity.

2. Implementing the 80/20 Pareto RuleChallenge:* Identifying the specific 20% of customers driving 80% of total revenue.
Solution:* Engineered a multi-stage *Common Table Expression (CTE)* to aggregate total spend and filter the high-value segment.

AND MANY MORE



 Key Business Insights

Employee Performance Leaderboard*
Using *Window Functions* (ROW_NUMBER), I created a real-time ranking of sales staff.

Monthly Sales Trends*
Analysis of peak shopping periods to optimize inventory and staffing levels.
![Monthly Sales](./Screenshot%202026-03-12%20210429.png)

(./Screenshot%2026-03-12%210206.png)
Screenshot 2026-03-12 210306.png


SQL Skills Demonstrated
* *Advanced Joins:* 4-table relational joins.
* *Window Functions:* OVER(), PARTITION BY, and RANK().
* *CTEs:* Complex WITH clauses for modular query design.
