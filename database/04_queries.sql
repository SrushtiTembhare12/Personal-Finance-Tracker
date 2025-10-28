--JOINS

--A. INNER JOIN (Get all users and their income sources with amount.)
SELECT 
    u.name AS user_name,
    s.source_name,
    i.amount
FROM income i
INNER JOIN users u ON i.user_id = u.user_id
INNER JOIN income_sources s ON i.source_id = s.source_id;

--B. LEFT JOIN (Get each user’s total income and expenses)
SELECT 
    u.name, 
    u.country,
    COALESCE(SUM(i.amount), 0) AS total_income,
    COALESCE(SUM(e.amount), 0) AS total_expense
FROM users u
LEFT JOIN income i ON u.user_id = i.user_id
LEFT JOIN expenses e ON u.user_id = e.user_id
GROUP BY u.user_id, u.name, u.country;

--C. RIGHT JOIN (Show all expense categories, even if no user has used them yet.)
SELECT 
    c.category_name,
    e.amount,
    u.name AS user_name
FROM expenses e
RIGHT JOIN expense_categories c ON e.category_id = c.category_id
LEFT JOIN users u ON e.user_id = u.user_id;

--Important Queries

--D. AGGREGATE FUNCTIONS + GROUP BY (Calculate total savings for each user.)
SELECT 
    u.name,
    (SUM(i.amount) - SUM(e.amount)) AS net_savings
FROM users u
JOIN income i ON u.user_id = i.user_id
JOIN expenses e ON u.user_id = e.user_id
GROUP BY u.user_id, u.name;

--E. SUBQUERY (Show users who spent more than their budget.)
SELECT name 
FROM users
WHERE user_id IN (
    SELECT e.user_id
    FROM expenses e
    JOIN budgets b ON e.user_id = b.user_id
    GROUP BY e.user_id
    HAVING SUM(e.amount) > MAX(b.limit_amount)
);

--F. CASE STATEMENT (Show budget status for each user.)
SELECT 
    u.name, 
    b.limit_amount, 
    SUM(e.amount) AS total_expense,
    CASE
        WHEN SUM(e.amount) > b.limit_amount THEN 'Exceeded Budget'
        ELSE 'Within Budget'
    END AS status
FROM users u
JOIN budgets b ON u.user_id = b.user_id
JOIN expenses e ON u.user_id = e.user_id
GROUP BY u.user_id, u.name, b.limit_amount;

--G. WINDOW FUNCTION (Analytical Function) (Rank users by their total savings.)
SELECT 
    u.name,
    (SUM(i.amount) - SUM(e.amount)) AS total_savings,
    RANK() OVER (ORDER BY (SUM(i.amount) - SUM(e.amount)) DESC) AS saving_rank
FROM users u
JOIN income i ON u.user_id = i.user_id
JOIN expenses e ON u.user_id = e.user_id
GROUP BY u.user_id, u.name;

--H. DATA VALIDATION WITH CONSTRAINTS (Ensure only positive income amounts are allowed.)
ALTER TABLE income
ADD CONSTRAINT chk_amount CHECK (amount > 0);

--I. INDEXING FOR PERFORMANCE (Speed up queries on frequently joined columns.)
CREATE INDEX idx_user_id ON income(user_id);
CREATE INDEX idx_user_expense ON expenses(user_id);
