USE f1_championship;

-- Scénář 1: dodatečná klasifikace jezdce. Erik (angažmá 4) dojel v 1. velké ceně 2025
-- do cíle na 4. místě, takže se doplní pozice, body a status. Testuje se v_vysledky_jezdcu.

SELECT * FROM v_vysledky_jezdcu;

-- doplnění pozice, bodů a statusu "Dokončil"
UPDATE vysledek
SET pozice = 4, body = 12.0, status_id = 1
WHERE velka_cena_id = 1 AND angazma_id = 4;

SELECT * FROM v_vysledky_jezdcu;
