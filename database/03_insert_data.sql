--users table
INSERT INTO users (user_id, name, email, country)
VALUES
(1, 'Srushti Tembhare', 'srushti.tembhare@example.com', 'India'),
(2, 'Aarav Mehta', 'aarav.mehta@example.com', 'India'),
(3, 'Priya Sharma', 'priya.sharma@example.com', 'India'),
(4, 'John Smith', 'john.smith@example.com', 'USA'),
(5, 'Emily Brown', 'emily.brown@example.com', 'UK');

--income_sources table
INSERT INTO income_sources (source_id, source_name)
VALUES
(1, 'Salary'),
(2, 'Freelancing'),
(3, 'Investments'),
(4, 'Business'),
(5, 'Gift');

--income table
INSERT INTO income (income_id, user_id, source_id, amount, income_date)
VALUES
(1, 1, 1, 50000.00, '2025-10-01'),
(2, 1, 2, 12000.00, '2025-10-10'),
(3, 2, 1, 60000.00, '2025-10-05'),
(4, 3, 3, 8000.00, '2025-10-08'),
(5, 4, 4, 90000.00, '2025-10-03'),
(6, 5, 5, 5000.00, '2025-10-12');

--expense_categories table
INSERT INTO expense_categories (category_id, category_name)
VALUES
(1, 'Food'),
(2, 'Transportation'),
(3, 'Entertainment'),
(4, 'Bills'),
(5, 'Shopping');

--expenses table
INSERT INTO expenses (expense_id, user_id, category_id, amount, expense_date)
VALUES
(1, 1, 1, 2500.00, '2025-10-02'),
(2, 1, 4, 1800.00, '2025-10-06'),
(3, 2, 2, 1200.00, '2025-10-07'),
(4, 3, 3, 1500.00, '2025-10-09'),
(5, 4, 5, 5000.00, '2025-10-10'),
(6, 5, 1, 800.00, '2025-10-11');

--budgets table
INSERT INTO budgets (budget_id, user_id, month_year, limit_amount)
VALUES
(1, 1, '2025-10', 20000.00),
(2, 2, '2025-10', 15000.00),
(3, 3, '2025-10', 10000.00),
(4, 4, '2025-10', 25000.00),
(5, 5, '2025-10', 12000.00);

--goals table
INSERT INTO goals (goal_id, user_id, goal_name, target_amount, progress)
VALUES
(1, 1, 'Buy a Laptop', 60000.00, 15000.00),
(2, 2, 'Vacation Trip', 40000.00, 10000.00),
(3, 3, 'New Phone', 30000.00, 5000.00),
(4, 4, 'Invest in Stocks', 100000.00, 40000.00),
(5, 5, 'Emergency Fund', 20000.00, 8000.00);
