-- ============================================================
-- FinSight AI
-- Analytics Queries
-- ============================================================

USE finsight_ai;


-- ============================================================
-- 1. VIEW ALL EXPENSES
-- ============================================================

SELECT *
FROM expenses;


-- ============================================================
-- 2. EXPENSES WITH CATEGORY
-- ============================================================

SELECT
    e.id,
    e.amount,
    e.description,
    e.expense_date,
    c.name AS category
FROM expenses e
JOIN categories c
    ON e.category_id = c.id
WHERE e.user_id = 1
ORDER BY e.expense_date DESC;


-- ============================================================
-- 3. TOTAL SPENDING
-- ============================================================

SELECT
    SUM(amount) AS total_spending
FROM expenses
WHERE user_id = 1;


-- ============================================================
-- 4. CATEGORY-WISE SPENDING
-- ============================================================

SELECT
    c.name AS category,
    SUM(e.amount) AS total_spending
FROM expenses e
JOIN categories c
    ON e.category_id = c.id
WHERE e.user_id = 1
GROUP BY c.id, c.name
ORDER BY total_spending DESC;


-- ============================================================
-- 5. TOTAL INCOME
-- ============================================================

SELECT
    SUM(amount) AS total_income
FROM incomes
WHERE user_id = 1;


-- ============================================================
-- 6. INCOME VS EXPENSES
-- ============================================================

SELECT
    (
        SELECT COALESCE(SUM(amount), 0)
        FROM incomes
        WHERE user_id = 1
    ) AS total_income,

    (
        SELECT COALESCE(SUM(amount), 0)
        FROM expenses
        WHERE user_id = 1
    ) AS total_expenses;


-- ============================================================
-- 7. SAVINGS
-- ============================================================

SELECT
    (
        SELECT COALESCE(SUM(amount), 0)
        FROM incomes
        WHERE user_id = 1
    )
    -
    (
        SELECT COALESCE(SUM(amount), 0)
        FROM expenses
        WHERE user_id = 1
    )
    AS savings;


-- ============================================================
-- 8. SAVINGS RATE
-- ============================================================

SELECT
    ROUND(
        (
            (
                SELECT COALESCE(SUM(amount), 0)
                FROM incomes
                WHERE user_id = 1
            )
            -
            (
                SELECT COALESCE(SUM(amount), 0)
                FROM expenses
                WHERE user_id = 1
            )
        )
        /
        NULLIF(
            (
                SELECT COALESCE(SUM(amount), 0)
                FROM incomes
                WHERE user_id = 1
            ),
            0
        )
        * 100,
        2
    ) AS savings_rate;


-- ============================================================
-- 9. MONTHLY EXPENSES
-- ============================================================

SELECT
    YEAR(expense_date) AS year,
    MONTH(expense_date) AS month,
    SUM(amount) AS total_spending
FROM expenses
WHERE user_id = 1
GROUP BY
    YEAR(expense_date),
    MONTH(expense_date)
ORDER BY
    year,
    month;


-- ============================================================
-- 10. MONTHLY INCOME
-- ============================================================

SELECT
    YEAR(income_date) AS year,
    MONTH(income_date) AS month,
    SUM(amount) AS total_income
FROM incomes
WHERE user_id = 1
GROUP BY
    YEAR(income_date),
    MONTH(income_date)
ORDER BY
    year,
    month;


-- ============================================================
-- 11. BUDGET USAGE
-- ============================================================

SELECT
    b.name AS budget,
    b.amount AS budget_amount,
    COALESCE(SUM(e.amount), 0) AS total_spending
FROM budgets b
LEFT JOIN expenses e
    ON e.user_id = b.user_id
    AND e.expense_date BETWEEN b.start_date AND b.end_date
WHERE b.user_id = 1
GROUP BY
    b.id,
    b.name,
    b.amount;


-- ============================================================
-- 12. TOP SPENDING CATEGORY
-- ============================================================

SELECT
    c.name AS category,
    SUM(e.amount) AS total_spending
FROM expenses e
JOIN categories c
    ON e.category_id = c.id
WHERE e.user_id = 1
GROUP BY
    c.id,
    c.name
ORDER BY total_spending DESC
LIMIT 1;