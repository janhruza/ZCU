USE f1_championship;

-- tabulka se statusem výsledků
CREATE TABLE status_vysledku (
  status_id TINYINT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nazev VARCHAR(30) NOT NULL,
  CONSTRAINT uq_status_nazev UNIQUE (nazev)
) ENGINE=InnoDB;