# NovaTech Solutions — Financial Database Analysis (SQL Server)

## Project Overview
This project simulates a real-world financial database for a SaaS tech company 
called NovaTech Solutions. The goal is to design, populate, clean, and analyze 
financial data using SQL Server — demonstrating end-to-end data analyst skills.

---

## Tools Used
- SQL Server (Microsoft)
- SQL Server Management Studio (SSMS)

---

## Database Schema
The database consists of 5 interrelated tables:

| Table | Description |
|---|---|
| `departments` | Company cost centers |
| `employees` | Headcount & salary data |
| `products` | SaaS product catalog |
| `transactions` | Income & expense records |
| `monthly_targets` | Budget vs actual tracking |

---

## Project Phases

### Phase 1 — Database Schema Design
- Designed normalized schema with 5 tables
- Implemented primary keys, foreign keys & constraints
- Applied correct data types for financial data

### Phase 2 — Data Insertion
- Inserted 111+ realistic records across all tables
- Maintained referential integrity through foreign keys

### Phase 3 — Data Cleaning
- Identified and fixed NULL values using COALESCE
- Removed duplicate transactions using ROW_NUMBER()
- Fixed invalid negative salary using subquery AVG
- Removed test/dummy data using DELETE

### Phase 4 — Exploratory Data Analysis
- Employee distribution per department
- Salary analysis (AVG & SUM) by department
- Income vs Expense breakdown
- Best selling products by revenue
- Monthly revenue trends
- Transaction status breakdown

### Phase 5 — KPI Queries
- Net Profit (Revenue - Expenses)
- Month over Month Revenue Growth % using LAG()
- Budget Variance per Department using CASE WHEN
- Top 3 Revenue Generating Departments
- Employee Cost Ratio using multiple CTEs

---

## Key SQL Concepts Demonstrated
- DDL: CREATE TABLE, constraints, foreign keys
- DML: INSERT, UPDATE, DELETE
- Joins: INNER JOIN, LEFT JOIN
- Aggregations: SUM, AVG, COUNT
- Window Functions: LAG(), ROW_NUMBER()
- CTEs (Common Table Expressions)
- CASE WHEN statements
- Subqueries
- COALESCE for NULL handling

---

## Sample KPI Results

| KPI | Result |
|---|---|
| Best Selling Product | NovaSuite Pro (8 sales) |
| Top Revenue Department | Sales (72,978) |
| Highest Revenue Month | January |
| Departments Under Budget | Engineering, HR, Marketing |

---

## Author
**Samia Sharif**

