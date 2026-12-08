-- 大學生活小程式 SQLite 資料庫結構
-- 使用 SQLite；資料表包含餐廳、菜單、收藏、抽選紀錄、收支與月預算。

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS restaurants (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS menu_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    restaurant_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    price INTEGER NOT NULL CHECK (price > 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS favorite_foods (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price INTEGER NOT NULL CHECK (price >= 0),
    restaurant_name TEXT NOT NULL DEFAULT '未指定',
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(name, category, restaurant_name)
);

CREATE TABLE IF NOT EXISTS food_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price INTEGER NOT NULL CHECK (price >= 0),
    restaurant_name TEXT NOT NULL DEFAULT '未指定',
    picked_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS transactions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_date TEXT NOT NULL, -- YYYY-MM-DD
    type TEXT NOT NULL CHECK (type IN ('收入', '支出')),
    amount INTEGER NOT NULL CHECK (amount > 0),
    category TEXT NOT NULL,
    note TEXT NOT NULL DEFAULT '',
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS monthly_budgets (
    month TEXT PRIMARY KEY, -- YYYY-MM
    amount INTEGER NOT NULL CHECK (amount > 0),
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_transactions_date ON transactions(transaction_date);
CREATE INDEX IF NOT EXISTS idx_transactions_type ON transactions(type);
CREATE INDEX IF NOT EXISTS idx_menu_items_restaurant ON menu_items(restaurant_id);

-- 月份收支摘要範例：
-- SELECT substr(transaction_date, 1, 7) AS month,
--        SUM(CASE WHEN type='收入' THEN amount ELSE 0 END) AS income,
--        SUM(CASE WHEN type='支出' THEN amount ELSE 0 END) AS expense
-- FROM transactions
-- GROUP BY substr(transaction_date, 1, 7)
-- ORDER BY month DESC;

-- 每週支出範例（SQLite strftime('%W') 以週數分組）：
-- SELECT substr(transaction_date,1,4) AS year,
--        strftime('%W', transaction_date) AS week,
--        SUM(amount) AS weekly_expense
-- FROM transactions
-- WHERE type='支出'
-- GROUP BY year, week
-- ORDER BY year, week;
