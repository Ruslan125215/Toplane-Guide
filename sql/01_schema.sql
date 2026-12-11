
-- sql/01_schema.sql

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS build_items;
DROP TABLE IF EXISTS builds;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS champions;

CREATE TABLE champions (
    champion_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(50) NOT NULL,
    role VARCHAR(30) NOT NULL,
    difficulty VARCHAR(20),
    damage_type VARCHAR(20)
);

CREATE TABLE items (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(80) NOT NULL,
    price INTEGER NOT NULL,
    item_type VARCHAR(30)
);

CREATE TABLE builds (
    build_id INTEGER PRIMARY KEY AUTOINCREMENT,
    champion_id INTEGER NOT NULL,
    build_name VARCHAR(80) NOT NULL,
    playstyle VARCHAR(50),
    description TEXT,
    FOREIGN KEY (champion_id)
        REFERENCES champions(champion_id)
);

CREATE TABLE build_items (
    build_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    item_order INTEGER NOT NULL,
    quantity INTEGER DEFAULT 1,
    PRIMARY KEY (build_id, item_id),
    FOREIGN KEY (build_id)
        REFERENCES builds(build_id),
    FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);
