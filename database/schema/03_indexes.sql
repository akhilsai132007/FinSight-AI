-- ============================================================
-- FinSight AI
-- Database Indexes
-- ============================================================

USE finsight_ai;


-- ============================================================
-- USERS
-- ============================================================

CREATE INDEX idx_users_created_at
ON users(created_at);


-- ============================================================
-- CATEGORIES
-- ============================================================

CREATE INDEX idx_categories_user_id
ON categories(user_id);

CREATE INDEX idx_categories_type
ON categories(type);


-- ============================================================
-- EXPENSES
-- ============================================================

CREATE INDEX idx_expenses_user_id
ON expenses(user_id);

CREATE INDEX idx_expenses_category_id
ON expenses(category_id);

CREATE INDEX idx_expenses_date
ON expenses(expense_date);

CREATE INDEX idx_expenses_user_date
ON expenses(user_id, expense_date);

CREATE INDEX idx_expenses_user_category
ON expenses(user_id, category_id);


-- ============================================================
-- INCOMES
-- ============================================================

CREATE INDEX idx_incomes_user_id
ON incomes(user_id);

CREATE INDEX idx_incomes_date
ON incomes(income_date);

CREATE INDEX idx_incomes_user_date
ON incomes(user_id, income_date);


-- ============================================================
-- BUDGETS
-- ============================================================

CREATE INDEX idx_budgets_user_id
ON budgets(user_id);

CREATE INDEX idx_budgets_dates
ON budgets(start_date, end_date);


-- ============================================================
-- BUDGET CATEGORIES
-- ============================================================

CREATE INDEX idx_budget_categories_budget_id
ON budget_categories(budget_id);

CREATE INDEX idx_budget_categories_category_id
ON budget_categories(category_id);


-- ============================================================
-- FINANCIAL INSIGHTS
-- ============================================================

CREATE INDEX idx_financial_insights_user_id
ON financial_insights(user_id);

CREATE INDEX idx_financial_insights_created_at
ON financial_insights(created_at);


-- ============================================================
-- ML PREDICTIONS
-- ============================================================

CREATE INDEX idx_ml_predictions_user_id
ON ml_predictions(user_id);

CREATE INDEX idx_ml_predictions_type
ON ml_predictions(prediction_type);

CREATE INDEX idx_ml_predictions_created_at
ON ml_predictions(created_at);