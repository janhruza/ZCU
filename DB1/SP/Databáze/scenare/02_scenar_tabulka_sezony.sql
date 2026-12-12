USE f1_championship;

-- Scénář 2: penalizace jezdce a přepočet bodů v šampionátu. Adamovi (angažmá 1) se
-- v 1. velké ceně 2025 odečtou 5 bodů. Testuje se v_tabulka_sezony.

SELECT * FROM v_tabulka_sezony
ORDER BY `Rok sezóny`, `Body (celkem)` DESC;

-- penalizace: 25 -> 20 bodů
UPDATE vysledek
SET body = 20.0
WHERE velka_cena_id = 1 AND angazma_id = 1;

SELECT * FROM v_tabulka_sezony
ORDER BY `Rok sezóny`, `Body (celkem)` DESC;
