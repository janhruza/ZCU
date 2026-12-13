USE f1_championship;

-- tabulka výsledků angažmá v jednotlivých závodech
CREATE TABLE vysledek (
    velka_cena_id INT NOT NULL,
    angazma_id INT NOT NULL,
    pozice TINYINT,
    body DECIMAL(4, 1) NOT NULL DEFAULT 0.0,
    status_id TINYINT NOT NULL,
    PRIMARY KEY (velka_cena_id, angazma_id),
    CONSTRAINT uq_vys_pozice UNIQUE(velka_cena_id, pozice),
    CONSTRAINT fk_vys_velka_cena FOREIGN KEY (velka_cena_id) REFERENCES velka_cena (velka_cena_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_vys_angazma FOREIGN KEY (angazma_id) REFERENCES angazma (angazma_id) ON UPDATE CASCADE,
    CONSTRAINT fk_vys_status FOREIGN KEY (status_id) REFERENCES status_vysledku (status_id) ON UPDATE CASCADE
) ENGINE=InnoDB;