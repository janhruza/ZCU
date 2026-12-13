USE f1_championship;

-- testovací data: velké ceny obou sezón
INSERT INTO velka_cena (velka_cena_id, nazev, datum, rok_sezony, okruh_id) VALUES
(1, 'Velká cena Severní', '2025-04-06', 2025, 1),
(2, 'Velká cena Jižní', '2025-05-18', 2025, 2),
(3, 'Velká cena Pobřežní', '2025-07-13', 2025, 3),
(4, 'Velká cena Severní', '2026-04-05', 2026, 1),
(5, 'Velká cena Jižní', '2026-05-17', 2026, 2),
(6, 'Velká cena Pobřežní', '2026-07-12', 2026, 3);
