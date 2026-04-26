-- Query 1: Calculate Total Spending
SELECT SUM(amount) AS total_spending
FROM expenses;

-- Query 2: Generate Monthly Spending Report
SELECT month, SUM(amount) AS total_spent
FROM expenses
GROUP BY month
ORDER BY total_spent DESC;

-- Query 3: Analyze Spending by Category
SELECT category, SUM(amount) AS total_spent
FROM expenses
GROUP BY category
ORDER BY total_spent DESC;

-- Query 4: Analyze Spending by Payment Method
SELECT payment_method, SUM(amount) AS total_spent
FROM expenses
GROUP BY payment_method
ORDER BY total_spent DESC;

-- Query 5: Track Daily Spending Trends
SELECT date, SUM(amount) AS daily_total
FROM expenses
GROUP BY date
ORDER BY date;

-- Query 6: Calculate Average Expense by Category
SELECT category, ROUND(AVG(amount), 2) AS average_expense
FROM expenses
GROUP BY category
ORDER BY average_expense DESC;