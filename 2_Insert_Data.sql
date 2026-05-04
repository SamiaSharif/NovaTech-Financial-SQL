-- ====================================================
-- NovaTech Solutions Financial DB
-- Phase 2: Inserting Values in Database Schema Design
-- ====================================================

-- Table 1 --
INSERT INTO departments (department_name, location, created_date)
VALUES
  ('Engineering',     'Lahore',     '2018-03-01'),
  ('Sales',           'Karachi',    '2018-03-01'),
  ('Marketing',       'Islamabad',  '2018-06-15'),
  ('Finance',         'Lahore',     '2018-03-01'),
  ('Human Resources', 'Karachi',    '2019-01-10'),
  ('Operations',      'Islamabad',  '2019-04-20');

 -- Table 2 --
INSERT INTO products (product_name, price, category, status, launch_date)
VALUES
  ('NovaSuite Pro',      4999.00, 'Subscription',     'Active',         '2019-06-01'),
  ('NovaSuite Basic',    1999.00, 'Subscription',     'Active',         '2019-06-01'),
  ('NovaCloud Storage',  2499.00, 'Add-on',           'Active',         '2020-01-15'),
  ('NovaAnalytics',      3499.00, 'Subscription',     'Active',         '2020-09-01'),
  ('NovaSupport Plus',   999.00,  'One-time License', 'Active',         '2021-03-10'),
  ('NovaLegacy v1',      799.00,  'One-time License', 'Discontinued',   '2018-01-01');

-- Table 3 --
INSERT INTO employees (first_name, last_name, department_id, salary, hire_date, job_title, employment_status, email)
VALUES
  ('Ali',      'Hassan',   1, 150000.00, '2019-02-01', 'Senior Engineer',      'Active',     'ali.hassan@novatech.com'),
  ('Sara',     'Khan',     1, 120000.00, '2020-05-15', 'Software Engineer',    'Active',     'sara.khan@novatech.com'),
  ('Usman',    'Raza',     1, 130000.00, '2019-08-20', 'Software Engineer',    'Active',     'usman.raza@novatech.com'),
  ('Ayesha',   'Malik',    2, 110000.00, '2020-01-10', 'Sales Manager',        'Active',     'ayesha.malik@novatech.com'),
  ('Bilal',    'Ahmed',    2, 95000.00,  '2021-03-01', 'Sales Executive',      'Active',     'bilal.ahmed@novatech.com'),
  ('Hina',     'Qureshi',  2, 90000.00,  '2021-07-15', 'Sales Executive',      'Resigned',   'hina.qureshi@novatech.com'),
  ('Zara',     'Sheikh',   3, 105000.00, '2020-09-01', 'Marketing Manager',    'Active',     'zara.sheikh@novatech.com'),
  ('Omar',     'Farooq',   3, 88000.00,  '2022-01-20', 'Marketing Analyst',    'Active',     'omar.farooq@novatech.com'),
  ('Fatima',   'Siddiqui', 4, 140000.00, '2019-03-15', 'Finance Manager',      'Active',     'fatima.siddiqui@novatech.com'),
  ('Kamran',   'Javed',    4, 115000.00, '2020-11-01', 'Financial Analyst',    'Active',     'kamran.javed@novatech.com'),
  ('Nadia',    'Iqbal',    5, 100000.00, '2019-06-01', 'HR Manager',           'Active',     'nadia.iqbal@novatech.com'),
  ('Tariq',    'Butt',     5, 85000.00,  '2021-09-10', 'HR Executive',         'Active',     'tariq.butt@novatech.com'),
  ('Sana',     'Nawaz',    6, 95000.00,  '2020-04-01', 'Operations Manager',   'Active',     'sana.nawaz@novatech.com'),
  ('Hamza',    'Chaudhry', 6, 80000.00,  '2022-02-15', 'Operations Analyst',   'Active',     'hamza.chaudhry@novatech.com'),
  ('Mehwish',  'Arif',     1, 125000.00, '2021-11-01', 'DevOps Engineer',      'Terminated', 'mehwish.arif@novatech.com');

-- Table 4 --
INSERT INTO transactions (amount, transaction_type, department_id, product_id, transaction_date, transaction_status, description)
VALUES
  (4999.00,  'Income',  2, 1, '2023-01-05', 'Completed', 'NovaSuite Pro - Client A'),
  (1999.00,  'Income',  2, 2, '2023-01-12', 'Completed', 'NovaSuite Basic - Client B'),
  (85000.00, 'Expense', 1, NULL, '2023-01-31', 'Completed', 'Engineering Salaries Jan'),
  (45000.00, 'Expense', 2, NULL, '2023-01-31', 'Completed', 'Sales Salaries Jan'),
  (2499.00,  'Income',  2, 3, '2023-01-20', 'Completed', 'NovaCloud Storage - Client C'),
  (3499.00,  'Income',  2, 4, '2023-02-03', 'Completed', 'NovaAnalytics - Client D'),
  (1999.00,  'Income',  2, 2, '2023-02-14', 'Completed', 'NovaSuite Basic - Client E'),
  (85000.00, 'Expense', 1, NULL, '2023-02-28', 'Completed', 'Engineering Salaries Feb'),
  (45000.00, 'Expense', 2, NULL, '2023-02-28', 'Completed', 'Sales Salaries Feb'),
  (30000.00, 'Expense', 3, NULL, '2023-02-15', 'Completed', 'Marketing Campaign Q1'),
  (4999.00,  'Income',  2, 1, '2023-03-07', 'Completed', 'NovaSuite Pro - Client F'),
  (999.00,   'Income',  2, 5, '2023-03-18', 'Completed', 'NovaSupport Plus - Client G'),
  (85000.00, 'Expense', 1, NULL, '2023-03-31', 'Completed', 'Engineering Salaries Mar'),
  (45000.00, 'Expense', 2, NULL, '2023-03-31', 'Completed', 'Sales Salaries Mar'),
  (15000.00, 'Expense', 6, NULL, '2023-03-20', 'Completed', 'Office Rent Q1'),
  (4999.00,  'Income',  2, 1, '2023-04-05', 'Completed', 'NovaSuite Pro - Client H'),
  (2499.00,  'Income',  2, 3, '2023-04-11', 'Completed', 'NovaCloud Storage - Client I'),
  (85000.00, 'Expense', 1, NULL, '2023-04-30', 'Completed', 'Engineering Salaries Apr'),
  (45000.00, 'Expense', 2, NULL, '2023-04-30', 'Completed', 'Sales Salaries Apr'),
  (20000.00, 'Expense', 3, NULL, '2023-04-22', 'Completed', 'Digital Marketing Apr'),
  (3499.00,  'Income',  2, 4, '2023-05-09', 'Completed', 'NovaAnalytics - Client J'),
  (1999.00,  'Income',  2, 2, '2023-05-17', 'Pending',   'NovaSuite Basic - Client K'),
  (85000.00, 'Expense', 1, NULL, '2023-05-31', 'Completed', 'Engineering Salaries May'),
  (45000.00, 'Expense', 2, NULL, '2023-05-31', 'Completed', 'Sales Salaries May'),
  (12000.00, 'Expense', 5, NULL, '2023-05-15', 'Completed', 'HR Recruitment Drive'),
  (4999.00,  'Income',  2, 1, '2023-06-04', 'Completed', 'NovaSuite Pro - Client L'),
  (2499.00,  'Income',  2, 3, '2023-06-19', 'Completed', 'NovaCloud Storage - Client M'),
  (85000.00, 'Expense', 1, NULL, '2023-06-30', 'Completed', 'Engineering Salaries Jun'),
  (45000.00, 'Expense', 2, NULL, '2023-06-30', 'Completed', 'Sales Salaries Jun'),
  (15000.00, 'Expense', 6, NULL, '2023-06-20', 'Completed', 'Office Rent Q2'),
  (3499.00,  'Income',  2, 4, '2023-07-08', 'Completed', 'NovaAnalytics - Client N'),
  (4999.00,  'Income',  2, 1, '2023-07-21', 'Completed', 'NovaSuite Pro - Client O'),
  (85000.00, 'Expense', 1, NULL, '2023-07-31', 'Completed', 'Engineering Salaries Jul'),
  (45000.00, 'Expense', 2, NULL, '2023-07-31', 'Completed', 'Sales Salaries Jul'),
  (25000.00, 'Expense', 3, NULL, '2023-07-10', 'Completed', 'Marketing Campaign Q3'),
  (1999.00,  'Income',  2, 2, '2023-08-06', 'Failed',    'NovaSuite Basic - Client P'),
  (2499.00,  'Income',  2, 3, '2023-08-14', 'Completed', 'NovaCloud Storage - Client Q'),
  (85000.00, 'Expense', 1, NULL, '2023-08-31', 'Completed', 'Engineering Salaries Aug'),
  (45000.00, 'Expense', 2, NULL, '2023-08-31', 'Completed', 'Sales Salaries Aug'),
  (8000.00,  'Expense', 4, NULL, '2023-08-25', 'Completed', 'Financial Audit Fees'),
  (4999.00,  'Income',  2, 1, '2023-09-03', 'Completed', 'NovaSuite Pro - Client R'),
  (999.00,   'Income',  2, 5, '2023-09-16', 'Completed', 'NovaSupport Plus - Client S'),
  (85000.00, 'Expense', 1, NULL, '2023-09-30', 'Completed', 'Engineering Salaries Sep'),
  (45000.00, 'Expense', 2, NULL, '2023-09-30', 'Completed', 'Sales Salaries Sep'),
  (15000.00, 'Expense', 6, NULL, '2023-09-20', 'Completed', 'Office Rent Q3'),
  (3499.00,  'Income',  2, 4, '2023-10-11', 'Completed', 'NovaAnalytics - Client T'),
  (4999.00,  'Income',  2, 1, '2023-10-25', 'Pending',   'NovaSuite Pro - Client U'),
  (85000.00, 'Expense', 1, NULL, '2023-10-31', 'Completed', 'Engineering Salaries Oct'),
  (45000.00, 'Expense', 2, NULL, '2023-10-31', 'Completed', 'Sales Salaries Oct'),
  (18000.00, 'Expense', 3, NULL, '2023-10-18', 'Completed', 'Social Media Campaign Oct'),
  (2499.00,  'Income',  2, 3, '2023-11-07', 'Completed', 'NovaCloud Storage - Client V'),
  (1999.00,  'Income',  2, 2, '2023-11-19', 'Completed', 'NovaSuite Basic - Client W'),
  (85000.00, 'Expense', 1, NULL, '2023-11-30', 'Completed', 'Engineering Salaries Nov'),
  (45000.00, 'Expense', 2, NULL, '2023-11-30', 'Completed', 'Sales Salaries Nov'),
  (10000.00, 'Expense', 5, NULL, '2023-11-22', 'Completed', 'Employee Training Program'),
  (4999.00,  'Income',  2, 1, '2023-12-05', 'Completed', 'NovaSuite Pro - Client X'),
  (3499.00,  'Income',  2, 4, '2023-12-14', 'Completed', 'NovaAnalytics - Client Y'),
  (85000.00, 'Expense', 1, NULL, '2023-12-31', 'Completed', 'Engineering Salaries Dec'),
  (45000.00, 'Expense', 2, NULL, '2023-12-31', 'Completed', 'Sales Salaries Dec'),
  (15000.00, 'Expense', 6, NULL, '2023-12-20', 'Completed', 'Office Rent Q4');

-- Table 5 --
INSERT INTO monthly_targets (department_id, month, year, budget_amount, actual_amount)
VALUES
  (1, 1,  2023, 90000.00,  85000.00),
  (1, 4,  2023, 90000.00,  88000.00),
  (1, 7,  2023, 92000.00,  95000.00),
  (1, 10, 2023, 92000.00,  89000.00),
  (2, 1,  2023, 50000.00,  45000.00),
  (2, 4,  2023, 50000.00,  52000.00),
  (2, 7,  2023, 55000.00,  48000.00),
  (2, 10, 2023, 55000.00,  57000.00),
  (3, 1,  2023, 35000.00,  30000.00),
  (3, 4,  2023, 25000.00,  20000.00),
  (3, 7,  2023, 30000.00,  25000.00),
  (3, 10, 2023, 25000.00,  18000.00),
  (4, 1,  2023, 10000.00,  8000.00),
  (4, 4,  2023, 10000.00,  9500.00),
  (4, 7,  2023, 10000.00,  8000.00),
  (4, 10, 2023, 10000.00,  11000.00),
  (5, 1,  2023, 15000.00,  12000.00),
  (5, 4,  2023, 12000.00,  10000.00),
  (5, 7,  2023, 12000.00,  15000.00),
  (5, 10, 2023, 12000.00,  10000.00),
  (6, 1,  2023, 18000.00,  15000.00),
  (6, 4,  2023, 18000.00,  16000.00),
  (6, 7,  2023, 18000.00,  15000.00),
  (6, 10, 2023, 18000.00,  17000.00);

