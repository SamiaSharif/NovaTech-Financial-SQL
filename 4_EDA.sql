-- ================================
-- NovaTech Solutions Financial DB
-- Phase 4: Exploratory Data Analysis
-- ================================

-- Q1: Employees per department
SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_employees DESC;

-- Q2: Salary analysis by department
SELECT d.department_name,
       AVG(e.salary) AS average_salary,
       SUM(e.salary) AS total_salary
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_salary DESC;

-- Q3: Total income vs expense
SELECT transaction_type,
       SUM(amount) AS total_amount
FROM transactions
WHERE transaction_status = 'Completed'
GROUP BY transaction_type;

-- Q4: Best selling product
SELECT p.product_name,
       COUNT(*) AS total_sales,
       SUM(t.amount) AS total_revenue
FROM transactions t
JOIN products p ON t.product_id = p.product_id
WHERE t.transaction_type = 'Income'
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- Q5: Monthly revenue trend
SELECT MONTH(transaction_date) AS month,
       SUM(amount) AS monthly_revenue
FROM transactions
WHERE transaction_type = 'Income'
AND transaction_status = 'Completed'
GROUP BY MONTH(transaction_date)
ORDER BY monthly_revenue DESC;

-- Q6: Transaction status breakdown
SELECT transaction_type,
       transaction_status,
       COUNT(*) AS number_of_transactions
FROM transactions
GROUP BY transaction_type, transaction_status;