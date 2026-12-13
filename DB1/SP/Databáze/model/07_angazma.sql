USE f1_championship;

-- tabulka angažmá: jezdec za daný tým v dané sezóně
CREATE TABLE angazma (
    angazma_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    rok_sezony SMALLINT NOT NULL,
    startovni_cislo SMALLINT NOT NULL,
    tym_id INT NOT NULL,
    CONSTRAINT fk_ang_sezona FOREIGN KEY (rok_sezony) REFERENCES sezona (rok) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ang_jezdec FOREIGN KEY (startovni_cislo) REFERENCES jezdec (startovni_cislo) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_ang_tym FOREIGN KEY (tym_id) REFERENCES tym (tym_id) ON UPDATE CASCADE,
    CONSTRAINT uq_ang_sezona_jezdec UNIQUE(rok_sezony, startovni_cislo)
) ENGINE=InnoDB;