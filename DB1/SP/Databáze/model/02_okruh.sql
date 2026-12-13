USE f1_championship;

-- tabulka okruhů
CREATE TABLE okruh (
  okruh_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
  nazev VARCHAR(100) NOT NULL,
  CONSTRAINT uq_okruh_nazev UNIQUE (nazev),
  delka_trati_km DECIMAL(5,3) NOT NULL
) ENGINE=InnoDB;