-- =============================================
-- Tabele de bază cu constrângeri de UNICITATE
-- =============================================
CREATE TABLE regiuni (
    regiune_id NUMBER(7) NOT NULL PRIMARY KEY,
    denumire VARCHAR2(40) NOT NULL UNIQUE, -- Regiunile sunt unice
    cod VARCHAR2(40) NOT NULL UNIQUE
);

CREATE TABLE orase (
    oras_id NUMBER(7) NOT NULL PRIMARY KEY,
    regiune_id NUMBER(7) NOT NULL,
    denumire VARCHAR2(40) NOT NULL,
    cod VARCHAR2(40) NOT NULL UNIQUE,
    CONSTRAINT fk_orase_regiuni FOREIGN KEY (regiune_id) REFERENCES regiuni(regiune_id),
    CONSTRAINT uq_orase_regiune UNIQUE (denumire, regiune_id) -- Un oraș nu poate apărea de două ori în aceeași regiune
);

CREATE TABLE locatii (
    locatie_id NUMBER(7) NOT NULL PRIMARY KEY,
    oras_id NUMBER(7) NOT NULL,
    judet VARCHAR2(40) NOT NULL,
    strada VARCHAR2(50) NOT NULL,
    numar NUMBER(3) NOT NULL,
    CONSTRAINT fk_locatii_orase FOREIGN KEY (oras_id) REFERENCES orase(oras_id),
    CONSTRAINT uq_locatie UNIQUE (strada, numar, oras_id) -- O locație nu poate fi duplicată în același oraș
);

CREATE TABLE magazine (
    magazin_id NUMBER(7) NOT NULL PRIMARY KEY,
    locatie_id NUMBER(7) NOT NULL,
    nume VARCHAR2(50) NOT NULL UNIQUE, -- Numele magazinelor sunt unice
    manager VARCHAR2(50) NOT NULL,
    CONSTRAINT fk_magazine_locatii FOREIGN KEY (locatie_id) REFERENCES locatii(locatie_id)
);

CREATE TABLE producatori (
    producator_id NUMBER(7) NOT NULL PRIMARY KEY,
    adresa_productie VARCHAR2(100) NOT NULL UNIQUE, -- Adresa de producție este unică
    nume VARCHAR2(50) NOT NULL UNIQUE
);

CREATE TABLE categorii (
    categorie_id NUMBER(7) NOT NULL PRIMARY KEY,
    nume VARCHAR2(50) NOT NULL UNIQUE, -- Categoriile sunt unice
    cod VARCHAR(4) NOT NULL UNIQUE
);

CREATE TABLE clienti (
    client_id NUMBER(7) NOT NULL PRIMARY KEY,
    email VARCHAR2(50) NOT NULL UNIQUE, -- Email unic per client
    username VARCHAR2(50) NOT NULL UNIQUE, -- Username unic
    parola VARCHAR2(50) NOT NULL,
    nume VARCHAR2(70) NOT NULL,
    data_nastere DATE NOT NULL,
    gen VARCHAR2(50) NOT NULL
);

CREATE TABLE oferte (
    oferta_id NUMBER(3) NOT NULL PRIMARY KEY,
    titlu VARCHAR2(50) NOT NULL UNIQUE, -- Titlul ofertei este unic
    procent_reducere NUMBER(2) NOT NULL,
    descriere VARCHAR2(50) NOT NULL,
    incepand_cu DATE NOT NULL,
    pana_la DATE NOT NULL,
    dupa_suma_de NUMBER(4) NOT NULL,
    CONSTRAINT chk_perioada_oferta CHECK (pana_la > incepand_cu) -- Validare perioadă ofertă
);

CREATE TABLE livrari (
    livrare_id NUMBER(7) NOT NULL PRIMARY KEY,
    metoda VARCHAR2(30) NOT NULL UNIQUE, 
    taxa NUMBER(3) NOT NULL,
    status NUMBER(1) NOT NULL
);

-- =============================================
-- Tabele cu constrângeri de CARDINALITATE
-- =============================================
CREATE TABLE produse (
    produs_id NUMBER(7) NOT NULL PRIMARY KEY,
    nume VARCHAR2(50) NOT NULL,
    stoc NUMBER(4) NOT NULL CHECK (stoc >= 0),
    gramaj FLOAT(2) NOT NULL,
    unitate_masura VARCHAR2(25) NOT NULL,
    pret FLOAT(2) NOT NULL CHECK (pret > 0),
    descriere VARCHAR2(100) NOT NULL,
    valabilitate NUMBER(2) NOT NULL,
    data_expirare DATE NOT NULL
);

-- Un produs poate avea MAXIM o resursă asociată (one-to-one)
CREATE TABLE resurse (
    resursa_id NUMBER(7) NOT NULL PRIMARY KEY,
    produs_id NUMBER(7) NOT NULL UNIQUE, -- Cheie unică pentru one-to-one
    nume VARCHAR2(50) NOT NULL,
    imagine VARCHAR2(50) NOT NULL,
    videoclip VARCHAR2(50),
    descriere VARCHAR2(50),
    CONSTRAINT fk_resurse_produse FOREIGN KEY (produs_id) REFERENCES produse(produs_id)
);

-- =============================================
-- Tabele de relație many-to-many
-- =============================================
CREATE TABLE producatori_magazine (
    producatori_magazine_id NUMBER(7) NOT NULL PRIMARY KEY,
    producator_id NUMBER(7) NOT NULL,
    magazin_id NUMBER(7) NOT NULL,
    CONSTRAINT fk_pm_producatori FOREIGN KEY (producator_id) REFERENCES producatori(producator_id),
    CONSTRAINT fk_pm_magazine FOREIGN KEY (magazin_id) REFERENCES magazine(magazin_id),
    CONSTRAINT uq_producator_magazin UNIQUE (producator_id, magazin_id) -- Un producător nu poate fi asociat de două ori cu același magazin
);

CREATE TABLE produse_categorii (
    produse_categorii_id NUMBER(7) NOT NULL PRIMARY KEY,
    produs_id NUMBER(7) NOT NULL,
    categorie_id NUMBER(7) NOT NULL,
    CONSTRAINT fk_pc_produse FOREIGN KEY (produs_id) REFERENCES produse(produs_id),
    CONSTRAINT fk_pc_categorii FOREIGN KEY (categorie_id) REFERENCES categorii(categorie_id),
    CONSTRAINT uq_produs_categorie UNIQUE (produs_id, categorie_id) -- Un produs nu poate fi în aceeași categorie de două ori
);

-- =============================================
-- Tabele de comenzi cu constrângeri de UNICITATE RELAȚIONALĂ
-- =============================================
CREATE TABLE comenzi (
    comanda_id NUMBER(7) NOT NULL PRIMARY KEY,
    client_id NUMBER(7) NOT NULL,
    oferta_id NUMBER(7),
    magazin_id NUMBER(7) NOT NULL,
    livrare_id NUMBER(7) NOT NULL,
    status VARCHAR2(25) NOT NULL CHECK (status IN ('procesare', 'livrare', 'finalizata', 'anulata')),
    data_procesare TIMESTAMP NOT NULL,
    data_primire TIMESTAMP NOT NULL,
    CONSTRAINT fk_comenzi_clienti FOREIGN KEY (client_id) REFERENCES clienti(client_id),
    CONSTRAINT fk_comenzi_oferte FOREIGN KEY (oferta_id) REFERENCES oferte(oferta_id),
    CONSTRAINT fk_comenzi_magazine FOREIGN KEY (magazin_id) REFERENCES magazine(magazin_id),
    CONSTRAINT fk_comenzi_livrari FOREIGN KEY (livrare_id) REFERENCES livrari(livrare_id),
    CONSTRAINT chk_data_comanda CHECK (data_primire > data_procesare) -- Validare date comanda
);

-- O comandă poate avea o SINGURĂ plată (one-to-one)
CREATE TABLE plati (
    plata_id NUMBER(7) NOT NULL PRIMARY KEY,
    comanda_id NUMBER(7) NOT NULL UNIQUE, -- Cheie unică pentru one-to-one
    metoda VARCHAR2(30) NOT NULL CHECK (metoda IN ('card', 'ramburs', 'transfer')),
    status NUMBER(1) NOT NULL CHECK (status IN (0, 1)),
    CONSTRAINT fk_plati_comenzi FOREIGN KEY (comanda_id) REFERENCES comenzi(comanda_id)
);

-- O comandă poate avea o SINGURĂ factură (one-to-one)
CREATE TABLE facturi (
    factura_id NUMBER(7) NOT NULL PRIMARY KEY,
    comanda_id NUMBER(7) NOT NULL UNIQUE, -- Cheie unică pentru one-to-one
    adresa_facturare VARCHAR2(100) NOT NULL,
    adresa_livrare VARCHAR2(100) NOT NULL,
    subtotal NUMBER(4) NOT NULL CHECK (subtotal >= 0),
    taxe NUMBER(4) NOT NULL CHECK (taxe >= 0),
    total NUMBER(4) NOT NULL CHECK (total >= 0),
    status NUMBER(1) NOT NULL CHECK (status IN (0, 1)),
    CONSTRAINT fk_facturi_comenzi FOREIGN KEY (comanda_id) REFERENCES comenzi(comanda_id)
);

-- =============================================
-- Alte tabele cu constrângeri
-- =============================================


CREATE TABLE adrese (
    adresa_id NUMBER(7) NOT NULL PRIMARY KEY,
    client_id NUMBER(7),
    oras_id NUMBER(7) NOT NULL,
    strada VARCHAR2(50) NOT NULL,
    numarul NUMBER(4),
    blocul NUMBER(4),
    scara VARCHAR2(5),
    apartamentul NUMBER(3),
    CONSTRAINT fk_adrese_clienti FOREIGN KEY (client_id) REFERENCES clienti(client_id),
    CONSTRAINT fk_adrese_orase FOREIGN KEY (oras_id) REFERENCES orase(oras_id),
    CONSTRAINT uq_adresa_client UNIQUE (client_id, strada, numarul, apartamentul) -- Un client nu poate avea aceeași adresă de două ori
);

CREATE TABLE producatori_produse (
    producatori_produse_id NUMBER(7) NOT NULL PRIMARY KEY,
    producator_id NUMBER(7) NOT NULL,
    produs_id NUMBER(7) NOT NULL,
    CONSTRAINT fk_pp_producatori FOREIGN KEY (producator_id) REFERENCES producatori(producator_id),
    CONSTRAINT fk_pp_produse FOREIGN KEY (produs_id) REFERENCES produse(produs_id),
    CONSTRAINT uq_producator_produs UNIQUE (producator_id, produs_id) -- Un producător nu poate vinde același produs de două ori
);

CREATE TABLE produse_comenzi (
    produse_comenzi_id NUMBER(7) NOT NULL PRIMARY KEY,
    produs_id NUMBER(7) NOT NULL,
    comanda_id NUMBER(7) NOT NULL,
    cantitate NUMBER(7) NOT NULL CHECK (cantitate > 0),
    CONSTRAINT fk_pc_produse2 FOREIGN KEY (produs_id) REFERENCES produse(produs_id),
    CONSTRAINT fk_pc_comenzi FOREIGN KEY (comanda_id) REFERENCES comenzi(comanda_id),
    CONSTRAINT uq_produs_comanda UNIQUE (produs_id, comanda_id) -- Un produs nu poate apărea de două ori în aceeași comandă
);