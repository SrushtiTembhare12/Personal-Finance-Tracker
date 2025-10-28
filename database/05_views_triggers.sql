--A. TRIGGER (Automatically update goal progress when a user earns income.)
DELIMITER //
CREATE TRIGGER update_goal_progress
AFTER INSERT ON income
FOR EACH ROW
BEGIN
    UPDATE goals
    SET progress = progress + (NEW.amount * 0.1)
    WHERE user_id = NEW.user_id;
END;
//
DELIMITER ;

--B. VIEW (Create a reusable view showing monthly savings summary.)
CREATE VIEW monthly_summary AS
SELECT 
    u.name,
    b.month_year,
    SUM(i.amount) AS total_income,
    SUM(e.amount) AS total_expense,
    (SUM(i.amount) - SUM(e.amount)) AS net_saving
FROM users u
JOIN income i ON u.user_id = i.user_id
JOIN expenses e ON u.user_id = e.user_id
JOIN budgets b ON u.user_id = b.user_id
GROUP BY u.user_id, u.name, b.month_year;
