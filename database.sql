-- 吉他社網站 SQLite 資料庫設計
-- 此檔案為後續接入後端時使用；目前 index.html 仍以前端 JavaScript 與 localStorage 為主。
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS members (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    display_name TEXT NOT NULL,
    role TEXT,
    introduction TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS activities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    description TEXT,
    activity_date TEXT,
    image_url TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS guestbook_messages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    display_name TEXT NOT NULL DEFAULT '匿名訪客',
    message TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS favorite_songs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    display_name TEXT NOT NULL DEFAULT '匿名社員',
    song_name TEXT NOT NULL,
    artist_name TEXT NOT NULL,
    recommendation_reason TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS practice_checklist (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    item_key TEXT NOT NULL UNIQUE,
    item_label TEXT NOT NULL,
    is_completed INTEGER NOT NULL DEFAULT 0 CHECK (is_completed IN (0, 1)),
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS chord_reference (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    chord_code TEXT NOT NULL UNIQUE,
    chord_name TEXT NOT NULL,
    fingering TEXT NOT NULL,
    instruction TEXT
);

CREATE INDEX IF NOT EXISTS idx_guestbook_created_at
    ON guestbook_messages(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_favorite_songs_created_at
    ON favorite_songs(created_at DESC);

-- 範例：讀取最新社員愛歌
-- SELECT display_name, song_name, artist_name, recommendation_reason, created_at
-- FROM favorite_songs
-- ORDER BY created_at DESC;
