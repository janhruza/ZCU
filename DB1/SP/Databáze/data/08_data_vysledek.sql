USE f1_championship;

INSERT INTO vysledek (velka_cena_id, angazma_id, pozice, body, status_id) VALUES

-- Velká cena 1 (2025)
(1, 1, 1, 25.0, 1),
(1, 2, 2, 18.0, 1),
(1, 3, 3, 15.0, 1),
(1, 4, NULL, 0.0, 2),

-- Velká cena 2 (2025)
(2, 1, 2, 18.0, 1),
(2, 2, 1, 25.0, 1),
(2, 3, 4, 12.0, 1),
(2, 4, NULL, 0.0, 3),

-- Velká cena 3 (2025)
(3, 1, 3, 15.0, 1),
(3, 2, NULL, 0.0, 2),
(3, 3, 1, 25.0, 1),
(3, 4, 2, 18.0, 1),

-- Velká cena 4 (2026)
(4, 5, 1, 25.0, 1),
(4, 6, 2, 18.0, 1),
(4, 7, NULL, 0.0, 3),
(4, 8, 3, 15.0, 1),

-- Velká cena 5 (2026)
(5, 5, 2, 18.0, 1),
(5, 6, 4, 12.0, 1),
(5, 7, 1, 25.0, 1),
(5, 8, NULL, 0.0, 2),

-- Velká cena 6 (2026)
(6, 5, NULL, 0.0, 2),
(6, 6, 1, 25.0, 1),
(6, 7, 3, 15.0, 1),
(6, 8, 2, 18.0, 1);

-- NULL ve sloupci pozice znamená,
-- že jezdec závod nedokončil