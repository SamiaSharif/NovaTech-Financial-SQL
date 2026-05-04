-- ================================
-- NovaTech Solutions Financial DB
-- Phase 1: Database Schema Design
-- ================================

-- 1. Departments
CREATE TABLE departments (
    department_id    INT PRIMARY KEY IDENTITY(1,1),
    department_name  VARCHAR(100) NOT NULL UNIQUE,
    location         VARCHAR(100),
    created_date     DATE
);

-- 2. Employees
CREATE TABLE employees (
    employee_id        INT PRIMARY KEY IDENTITY(1,1),
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    department_id      INT NOT NULL FOREIGN KEY REFERENCES departments(department_id),
    salary             DECIMAL(10,2),
    hire_date          DATE,
    job_title          VARCHAR(100),
    employment_status  VARCHAR(100),
    email              VARCHAR(100)
);

-- 3. Products
CREATE TABLE products (
    product_id    INT PRIMARY KEY IDENTITY(1,1),
    product_name  VARCHAR(100) NOT NULL UNIQUE,
    price         DECIMAL(10,2) NOT NULL,
    category      VARCHAR(100) NOT NULL,
    status        VARCHAR(50) NOT NULL,
    launch_date   DATE
);

-- 4. Transactions
CREATE TABLE transactions (
    transaction_id      INT PRIMARY KEY IDENTITY(1,1),
    amount              DECIMAL(10,2) NOT NULL,
    transaction_type    VARCHAR(50),
    department_id       INT NOT NULL FOREIGN KEY REFERENCES departments(department_id),
    product_id          INT NULL FOREIGN KEY REFERENCES products(product_id),
    transaction_date    DATE,
    transaction_status  VARCHAR(50) NOT NULL,
    description         VARCHAR(100)
);

-- 5. Monthly Targets
CREATE TABLE monthly_targets (
    target_id      INT PRIMARY KEY IDENTITY(1,1),
    department_id  INT NOT NULL FOREIGN KEY REFERENCES departments(department_id),
    month          INT NOT NULL,
    year           INT NOT NULL,
    budget_amount  DECIMAL(10,2) NOT NULL,
    actual_amount  DECIMAL(10,2) NOT NULL
);