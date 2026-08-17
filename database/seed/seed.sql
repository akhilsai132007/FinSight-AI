-- ============================================================
-- FinSight AI
-- Development Seed Data
-- ============================================================

USE finsight_ai;


-- ============================================================
-- USERS
-- ============================================================

INSERT INTO users (
    name,
    email,
    password_hash
)
VALUES
(
    'Demo User',
    'demo@finsight.local',
    'demo_password_hash'
);


-- ============================================================
-- CATEGORIES
-- ============================================================

INSERT INTO categories (
    user_id,
    name,
    type
)
VALUES
(NULL, 'Food', 'EXPENSE'),
(NULL, 'Transport', 'EXPENSE'),
(NULL, 'Shopping', 'EXPENSE'),
(NULL, 'Entertainment', 'EXPENSE'),
(NULL, 'Education', 'EXPENSE'),
(NULL, 'Bills', 'EXPENSE'),
(NULL, 'Healthcare', 'EXPENSE'),
(NULL, 'Salary', 'INCOME'),
(NULL, 'Freelancing', 'INCOME');


-- ============================================================
-- EXPENSES
-- ============================================================

INSERT INTO expenses (
    user_id,
    category_id,
    amount,
    description,
    expense_date
)
VALUES
(
    1,
    1,
    250.00,
    'Dinner',
    '2026-08-01'
),
(
    1,
    2,
    120.00,
    'Auto ride',
    '2026-08-03'
),
(
    1,
    3,
    850.00,
    'Clothes',
    '2026-08-05'
),
(
    1,
    1,
    180.00,
    'Lunch',
    '2026-08-07'
),
(
    1,
    4,
    500.00,
    'Movie',
    '2026-08-10'
);


-- ============================================================
-- INCOMES
-- ============================================================

INSERT INTO incomes (
    user_id,
    source,
    amount,
    description,
    income_date
)
VALUES
(
    1,
    'Salary',
    40000.00,
    'Monthly salary',
    '2026-08-01'
),
(
    1,
    'Freelancing',
    5000.00,
    'Backend project',
    '2026-08-08'
);


-- ============================================================
-- BUDGET
-- ============================================================

INSERT INTO budgets (
    user_id,
    name,
    amount,
    start_date,
    end_date
)
VALUES
(
    1,
    'August 2026 Budget',
    30000.00,
    '2026-08-01',
    '2026-08-31'
);


-- ============================================================
-- BUDGET CATEGORIES
-- ============================================================

INSERT INTO budget_categories (
    budget_id,
    category_id,
    amount
)
VALUES
(1, 1, 5000.00),
(1, 2, 3000.00),
(1, 3, 7000.00),
(1, 4, 3000.00),
(1, 5, 3000.00);


-- ============================================================
-- FINANCIAL INSIGHT
-- ============================================================

INSERT INTO financial_insights (
    user_id,
    insight_type,
    content
)
VALUES
(
    1,
    'MONTHLY_SUMMARY',
    'Your spending is currently within your monthly budget.'
);


-- ============================================================
-- ML PREDICTION
-- ============================================================

INSERT INTO ml_predictions (
    user_id,
    prediction_type,
    prediction,
    confidence
)
VALUES
(
    1,
    'CATEGORY_PREDICTION',
    JSON_OBJECT(
        'description', 'Dinner at restaurant',
        'predicted_category', 'Food'
    ),
    0.9500
);