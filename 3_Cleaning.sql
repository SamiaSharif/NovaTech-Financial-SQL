-- ================================
-- NovaTech Solutions Financial DB
-- Phase 3: Data Cleaning
-- ================================

-- Problem 1: NULL employment status
-- Before
SELECT employment_status, COUNT(*) AS count
FROM employees
GROUP BY employment_status;

-- Fix
UPDATE employees
SET employment_status = COALESCE(employment_status, 'Active')
WHERE employment_status IS NULL;

-- Verify
SELECT employment_status, COUNT(*) AS count
FROM employees
GROUP BY employment_status;

-- ================================
-- Problem 2: Invalid Salary
-- ================================

-- Find
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary < 0;

-- Fix
UPDATE employees
SET salary = (
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = 1
    AND salary > 0
)
WHERE employee_id = 19;

-- Verify
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE employee_id = 19;

-- ================================
-- Problem 3: Duplicate Transactions
-- ================================

-- Find
SELECT amount, transaction_type, department_id,
       product_id, transaction_date, description,
       COUNT(*) AS duplicate_count
FROM transactions
GROUP BY amount, transaction_type, department_id,
         product_id, transaction_date, description
HAVING COUNT(*) > 1;

-- Fix
WITH duplicates AS (
    SELECT transaction_id,
           ROW_NUMBER() OVER (
               PARTITION BY amount, transaction_type, department_id,
                            product_id, transaction_date, description
               ORDER BY transaction_id
           ) AS row_num
    FROM transactions
)
DELETE FROM duplicates
WHERE row_num > 1;

-- Verify
SELECT amount, transaction_type, department_id,
       product_id, transaction_date, description,
       COUNT(*) AS count
FROM transactions
GROUP BY amount, transaction_type, department_id,
         product_id, transaction_date, description
HAVING COUNT(*) > 1;

-- ================================
-- Problem 4: Test Data Removal
-- ================================

-- Find
SELECT employee_id, first_name, last_name, job_title
FROM employees
WHERE first_name = 'Test';

-- Fix
DELETE FROM employees
WHERE first_name = 'Test';

-- Verify
SELECT employee_id, first_name, last_name, job_title
FROM employees
WHERE first_name = 'Test';