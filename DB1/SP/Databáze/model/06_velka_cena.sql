USE f1_championship;

-- tabulka velkých cen (závodů) v jednotlivých sezónách
CREATE TABLE velka_cena (
    velka_cena_id INT PRIMARY KEY AUTO_INCREMENT,
    nazev VARCHAR(100) NOT NULL,
    datum DATE NOT NULL,
    rok_sezony SMALLINT NOT NULL,
    okruh_id INT NOT NULL,
    CONSTRAINT uq_vc_nazev_datum UNIQUE(nazev, datum),
    CONSTRAINT fk_vc_okruh FOREIGN KEY (okruh_id) REFERENCES okruh (okruh_id) ON UPDATE CASCADE,
    CONSTRAINT fk_vc_sezona FOREIGN KEY (rok_sezony) REFERENCES sezona (rok) ON UPDATE CASCADE
) ENGINE=InnoDB;