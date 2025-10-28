--users table (Stores basic user info.)
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    country VARCHAR(50)
);

--income_sources table (Normalization step — separate table for all possible income sources.)
CREATE TABLE income_sources (
    source_id INT PRIMARY KEY AUTO_INCREMENT,
    source_name VARCHAR(100)
);

--income table (Tracks income entries.)
CREATE TABLE income (
    income_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    source_id INT,
    amount DECIMAL(10,2),
    income_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (source_id) REFERENCES income_sources(source_id)
);

--expense_categories table (Separate table for category normalization.)
 CREATE TABLE expense_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);

--expenses table (Tracks expenses made by each user.)
CREATE TABLE expenses (
    expense_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    category_id INT,
    amount DECIMAL(10,2),
    expense_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES expense_categories(category_id)
);

--budgets table (Defines each user’s monthly budget.)
CREATE TABLE budgets (
    budget_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    month_year VARCHAR(10),
    limit_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

--goals table (Defines user’s saving goals.)
CREATE TABLE goals (
    goal_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    goal_name VARCHAR(100),
    target_amount DECIMAL(10,2),
    progress DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


