USE f1_championship;

-- tabulka týmů
CREATE TABLE tym (
    tym_id INT PRIMARY KEY AUTO_INCREMENT,
    nazev VARCHAR(100) NOT NULL,
    rok_zalozeni SMALLINT NOT NULL,
    CONSTRAINT uq_tym_nazev_rok UNIQUE (nazev, rok_zalozeni)
) ENGINE=InnoDB;