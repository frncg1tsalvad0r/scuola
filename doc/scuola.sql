DROP DATABASE scuola IF EXISTS;
CREATE DATABASE scuola;
USE scuola;

/* tabella delle classi */
CREATE TABLE classi (
	cod INT,
	anno INT,
	sezione CHAR(5),
	PRIMARY KEY(cod)
);

CREATE TABLE studenti (
	matricola  CHAR(6),
	nome VARCHAR(50),
	cognome VARCHAR(50),
	data_nascita DATE,
	cod_classe INT,
	PRIMARY KEY(matricola),
	FOREIGN KEY (cod_classe) REFERENCES classi(cod)
);

CREATE TABLE voti (
	id INT,
	voto FLOAT,
	data DATE,
	tipo enum ('SCRITTO', 'ORALE', 'PRATICO'),
	matricola_studente CHAR(6),
	PRIMARY KEY (id),
	FOREIGN KEY (matricola_studente) REFERENCES studenti(matricola)
);

INSERT INTO classi VALUES (53, 5, 'D');


INSERT INTO studenti VALUES ('AAA23', 'Mario', 'Rossi', '2000-01-05', 53);

INSERT INTO voti VALUES (1, 9, '2026-12-12', 'ORALE', 'AAA23');