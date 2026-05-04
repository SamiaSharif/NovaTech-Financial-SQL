-- ================================
-- NovaTech Solutions Financial DB
-- Phase 5: KPI Queries
-- ================================

-- KPI 1: Total Revenue, Expense & Net Profit
WITH summary AS (
    SELECT
        SUM(CASE WHEN transaction_type = 'Income'
            THEN amount ELSE 0 END) AS total_revenue,
        SUM(CASE WHEN transaction_type = 'Expense'
            THEN amount ELSE 0 END) AS total_expense
    FROM transactions
    WHERE transaction_status = 'Completed'
)
SELECT
    total_revenue,
    total_expense,
    total_revenue - total_expense AS net_profit
FROM summary;

-- KPI 2: Month over Month Revenue Growth
WITH monthly_revenue AS (
    SELECT
        MONTH(transaction_date) AS month,
        SUM(amount) AS total_revenue
    FROM transactions
    WHERE transaction_type = 'Income'
    AND transaction_status = 'Completed'
    GROUP BY MONTH(transaction_date)
)
SELECT
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month))
        / LAG(total_revenue) OVER (ORDER BY month) * 100, 2
    ) AS growth_percentage
FROM monthly_revenue
ORDER BY month;

-- KPI 3: Budget Variance per Department
SELECT d.department_name,
       mt.month,
       mt.budget_amount,
       mt.actual_amount,
       mt.actual_amount - mt.budget_amount AS budget_variance,
       CASE
           WHEN mt.actual_amount <= mt.budget_amount
           THEN 'Under Budget'
           ELSE 'Overspent'
       END AS status
FROM monthly_targets mt
JOIN departments dt ON mt.department_id = dt.department_id
JOIN departments d ON mt.department_id = d.department_id
ORDER BY d.department_name, mt.month;

-- KPI 4: Top 3 Performing Departments by Revenue
SELECT TOP 3 d.department_name,
       SUM(t.amount) AS total_revenue
FROM transactions t
JOIN departments d ON d.department_id = t.department_id
WHERE t.transaction_type = 'Income'
AND t.transaction_status = 'Completed'
GROUP BY d.department_name
ORDER BY total_revenue DESC;

-- KPI 5: Employee Cost Ratio
WITH salary_total AS (
    SELECT SUM(salary) AS total_salary
    FROM employees
    WHERE employment_status = 'Active'
),
revenue_total AS (
    SELECT SUM(amount) AS total_revenue
    FROM transactions
    WHERE transaction_type = 'Income'
    AND transaction_status = 'Completed'
)
SELECT
    s.total_salary,
    r.total_revenue,
    ROUND(s.total_salary / r.total_revenue * 100, 2) AS cost_ratio_percentage
FROM salary_total s, revenue_total r;