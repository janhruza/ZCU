USE f1_championship;

-- Pohled: celkové body a počet vítězství jezdce v jedné sezóně (pořadí šampionátu).
-- Projekce: vybrané sloupce a agregace (SUM, COUNT).
-- Selekce: HAVING vybere pouze jezdce, kteří v sezóně získali alespoň jeden bod.
-- Spojení: angazma -> jezdec, tym a vysledek.

CREATE OR REPLACE VIEW v_tabulka_sezony AS
SELECT
    a.rok_sezony                                   AS "Rok sezóny",
    j.jmeno                                        AS "Jméno",
    j.prijmeni                                     AS "Příjmení",
    t.nazev                                        AS "Tým",
    COUNT(v.velka_cena_id)                         AS "Počet závodů",
    SUM(CASE WHEN v.pozice = 1 THEN 1 ELSE 0 END)  AS "Vítězství",
    SUM(v.body)                                    AS "Body (celkem)"
FROM angazma a
JOIN jezdec j   ON j.startovni_cislo = a.startovni_cislo
JOIN tym t      ON t.tym_id = a.tym_id
JOIN vysledek v ON v.angazma_id = a.angazma_id
GROUP BY a.angazma_id, a.rok_sezony, j.jmeno, j.prijmeni, t.nazev
HAVING SUM(v.body) > 0;
