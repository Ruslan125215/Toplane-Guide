
-- sql/02_data.sql

PRAGMA foreign_keys = ON;

-- Šampioni
INSERT INTO champions (name, role, difficulty, damage_type) VALUES
('Darius', 'Top', 'Medium', 'Physical'),
('Garen', 'Top', 'Easy', 'Physical'),
('Mordekaiser', 'Top', 'Medium', 'Magic'),
('Jax', 'Top', 'Hard', 'Physical'),
('Aatrox', 'Top', 'Hard', 'Physical'),
('Sett', 'Top', 'Medium', 'Physical'),
('Renekton', 'Top', 'Medium', 'Physical'),
('Ornn', 'Top', 'Medium', 'Mixed');

-- Předměty
INSERT INTO items (name, price, item_type) VALUES
('Doran Blade', 450, 'Starting'),
('Plated Steelcaps', 1200, 'Boots'),
('Trinity Force', 3333, 'Mythic-style/Core'),
('Black Cleaver', 3000, 'Damage'),
('Steraks Gage', 3100, 'Defense'),
('Ravenous Hydra', 3300, 'Damage'),
('Thornmail', 2450, 'Defense'),
('Randuin Omen', 2700, 'Defense');

-- Buildy
INSERT INTO builds
(champion_id, build_name, playstyle, description) VALUES
(1, 'Darius Bruiser', 'Bruiser', 'Damage and durability'),
(2, 'Garen Standard', 'Fighter', 'Simple balanced build'),
(3, 'Mordekaiser AP', 'AP Bruiser', 'Magic damage and sustain'),
(4, 'Jax Splitpush', 'Splitpush', 'Strong in 1v1 fights'),
(5, 'Aatrox Sustain', 'Bruiser', 'Sustain and damage'),
(6, 'Sett Fighter', 'Fighter', 'Damage and durability'),
(7, 'Renekton Early', 'Aggressive', 'Strong early game'),
(8, 'Ornn Tank', 'Tank', 'High durability');

-- Spojovací tabulka
INSERT INTO build_items
(build_id, item_id, item_order, quantity) VALUES
(1, 1, 1, 1),
(1, 2, 2, 1),
(1, 3, 3, 1),
(1, 4, 4, 1),
(2, 1, 1, 1),
(2, 2, 2, 1),
(2, 5, 3, 1),
(3, 1, 1, 1),
(3, 3, 2, 1),
(3, 5, 3, 1),
(4, 1, 1, 1),
(4, 3, 2, 1),
(4, 6, 3, 1),
(5, 1, 1, 1),
(5, 4, 2, 1),
(5, 5, 3, 1),
(6, 1, 1, 1),
(6, 3, 2, 1),
(7, 1, 1, 1),
(7, 4, 2, 1),
(8, 2, 1, 1),
(8, 7, 2, 1),
(8, 8, 3, 1);
