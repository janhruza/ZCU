USE f1_championship;

-- tabulka jezdců
CREATE TABLE jezdec (
    startovni_cislo SMALLINT PRIMARY KEY,
    jmeno VARCHAR(50) NOT NULL,
    prijmeni VARCHAR(50) NOT NULL,
    statni_prislusnost VARCHAR(60) NOT NULL
) ENGINE=InnoDB;