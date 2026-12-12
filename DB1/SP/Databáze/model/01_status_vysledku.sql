USE f1_championship;

CREATE TABLE status_vysledku (
  status_id TINYINT PRIMARY KEY NOT NULL,
  nazev VARCHAR(30) NOT NULL,
  CONSTRAINT uq_status_nazev UNIQUE (nazev)
) ENGINE=InnoDB;