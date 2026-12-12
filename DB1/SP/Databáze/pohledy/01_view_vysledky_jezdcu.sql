USE f1_championship;

-- Pohled: výsledky jednotlivých jezdců v jednotlivých závodech.
-- Projekce: vybrané sloupce z pěti tabulek.
-- Selekce: pouze jezdci, kteří dojeli do cíle (pozice není NULL).
-- Spojení: vysledek -> angazma -> jezdec, tym, velka_cena, status_vysledku.

CREATE OR REPLACE VIEW v_vysledky_jezdcu AS
SELECT
    vc.rok_sezony   AS "Rok sezóny",
    vc.nazev        AS "Závod",
    vc.datum        AS "Datum",
    j.jmeno         AS "Jméno",
    j.prijmeni      AS "Příjmení",
    t.nazev         AS "Tým",
    v.pozice        AS "Pozice",
    v.body          AS "Body",
    s.nazev         AS "Status"
FROM vysledek v
JOIN angazma a        ON a.angazma_id = v.angazma_id
JOIN jezdec j         ON j.startovni_cislo = a.startovni_cislo
JOIN tym t            ON t.tym_id = a.tym_id
JOIN velka_cena vc    ON vc.velka_cena_id = v.velka_cena_id
JOIN status_vysledku s ON s.status_id = v.status_id
WHERE v.pozice IS NOT NULL;
