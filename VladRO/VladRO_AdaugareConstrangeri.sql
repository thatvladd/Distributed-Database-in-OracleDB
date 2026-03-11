--constrangeri de chei primare
ALTER TABLE regiuni_ro ADD CONSTRAINT pk_regiuni_ro PRIMARY KEY (regiune_id);

ALTER TABLE orase_ro ADD CONSTRAINT pk_orase_ro PRIMARY KEY (oras_id);

ALTER TABLE adrese_ro ADD CONSTRAINT pk_adrese_ro PRIMARY KEY (adresa_id);

ALTER TABLE clienti_ro ADD CONSTRAINT pk_clienti_ro PRIMARY KEY (client_id);

ALTER TABLE locatii_ro ADD CONSTRAINT pk_locatii_ro PRIMARY KEY (locatie_id);

ALTER TABLE magazine_ro ADD CONSTRAINT pk_magazine_ro PRIMARY KEY (magazin_id);

ALTER TABLE producatori_ro ADD CONSTRAINT pk_producatori_ro PRIMARY KEY (producator_id);

ALTER TABLE producatori_magazine_ro ADD CONSTRAINT pk_prod_mag_ro PRIMARY KEY (producatori_magazine_id);

ALTER TABLE produse_ro ADD CONSTRAINT pk_produse_ro PRIMARY KEY (produs_id);

ALTER TABLE producatori_produse_ro ADD CONSTRAINT pk_prod_prod_ro PRIMARY KEY (producatori_produse_id);

ALTER TABLE categorii_ro ADD CONSTRAINT pk_categorii_ro PRIMARY KEY (categorie_id);

ALTER TABLE produse_categorii_ro ADD CONSTRAINT pk_prod_cat_ro PRIMARY KEY (produse_categorii_id);

ALTER TABLE resurse_ro ADD CONSTRAINT pk_resurse_ro PRIMARY KEY (resursa_id);

ALTER TABLE livrari_ro ADD CONSTRAINT pk_livrari_ro PRIMARY KEY (livrare_id);

ALTER TABLE comenzi_ro ADD CONSTRAINT pk_comenzi_ro PRIMARY KEY (comanda_id);

ALTER TABLE plati_ro ADD CONSTRAINT pk_plati_ro PRIMARY KEY (plata_id);

ALTER TABLE facturi_ro ADD CONSTRAINT pk_facturi_ro PRIMARY KEY (factura_id);

ALTER TABLE oferte_ro ADD CONSTRAINT pk_oferte_ro PRIMARY KEY (oferta_id);

ALTER TABLE produse_comenzi_ro ADD CONSTRAINT pk_prod_com_ro PRIMARY KEY (produse_comenzi_id);

--constrangeri de unicitate
ALTER TABLE regiuni_ro ADD CONSTRAINT uq_regiuni_denumire_ro UNIQUE (denumire);
ALTER TABLE regiuni_ro ADD CONSTRAINT uq_regiuni_cod_ro UNIQUE (cod);

ALTER TABLE orase_ro ADD CONSTRAINT uq_orase_cod_ro UNIQUE (cod);
ALTER TABLE orase_ro ADD CONSTRAINT uq_orase_regiune_ro UNIQUE (denumire, regiune_id);

ALTER TABLE magazine_ro ADD CONSTRAINT uq_magazine_nume_ro UNIQUE (nume);

ALTER TABLE producatori_ro ADD CONSTRAINT uq_producatori_adresa_ro UNIQUE (adresa_productie);
ALTER TABLE producatori_ro ADD CONSTRAINT uq_producatori_nume_ro UNIQUE (nume);

ALTER TABLE categorii_ro ADD CONSTRAINT uq_categorii_nume_ro UNIQUE (nume);
ALTER TABLE categorii_ro ADD CONSTRAINT uq_categorii_cod_ro UNIQUE (cod);

ALTER TABLE clienti_ro ADD CONSTRAINT uq_clienti_email_ro UNIQUE (email);
ALTER TABLE clienti_ro ADD CONSTRAINT uq_clienti_username_ro UNIQUE (username);

ALTER TABLE oferte_ro ADD CONSTRAINT uq_oferte_titlu_ro UNIQUE (titlu);
ALTER TABLE oferte_ro ADD CONSTRAINT chk_perioada_oferta_ro CHECK (pana_la > incepand_cu);

ALTER TABLE livrari_ro ADD CONSTRAINT uq_livrari_metoda_ro UNIQUE (metoda);

ALTER TABLE produse_ro ADD CONSTRAINT chk_stoc_produse_ro CHECK (stoc >= 0);
ALTER TABLE produse_ro ADD CONSTRAINT chk_pret_produse_ro CHECK (pret > 0);

ALTER TABLE resurse_ro ADD CONSTRAINT uq_resurse_produs_ro UNIQUE (produs_id);

ALTER TABLE comenzi_ro ADD CONSTRAINT chk_status_comenzi_ro CHECK (status IN ('procesare', 'livrare', 'finalizata', 'anulata'));
ALTER TABLE comenzi_ro ADD CONSTRAINT chk_data_comenzi_ro CHECK (data_primire > data_procesare);

ALTER TABLE plati_ro ADD CONSTRAINT uq_plati_comanda_ro UNIQUE (comanda_id);
ALTER TABLE plati_ro ADD CONSTRAINT chk_plati_metoda_ro CHECK (metoda IN ('card', 'ramburs', 'transfer'));
ALTER TABLE plati_ro ADD CONSTRAINT chk_plati_status_ro CHECK (status IN (0, 1));

ALTER TABLE facturi_ro ADD CONSTRAINT uq_facturi_comanda_ro UNIQUE (comanda_id);
ALTER TABLE facturi_ro ADD CONSTRAINT chk_facturi_subtotal_ro CHECK (subtotal >= 0);
ALTER TABLE facturi_ro ADD CONSTRAINT chk_facturi_taxe_ro CHECK (taxe >= 0);
ALTER TABLE facturi_ro ADD CONSTRAINT chk_facturi_total_ro CHECK (total >= 0);
ALTER TABLE facturi_ro ADD CONSTRAINT chk_facturi_status_ro CHECK (status IN (0, 1));

ALTER TABLE produse_comenzi_ro ADD CONSTRAINT uq_produs_comanda_ro UNIQUE (produs_id, comanda_id);
ALTER TABLE produse_comenzi_ro ADD CONSTRAINT chk_cantitate_ro CHECK (cantitate > 0);

ALTER TABLE adrese_ro ADD CONSTRAINT uq_adresa_client_ro UNIQUE (client_id, strada, numarul, apartamentul);

ALTER TABLE locatii_ro ADD CONSTRAINT uq_locatii_ro UNIQUE (strada, numar, oras_id);

ALTER TABLE producatori_magazine_ro ADD CONSTRAINT uq_pm_ro UNIQUE (producator_id, magazin_id);

ALTER TABLE produse_categorii_ro ADD CONSTRAINT uq_pc_ro UNIQUE (produs_id, categorie_id);

ALTER TABLE producatori_produse_ro ADD CONSTRAINT uq_pp_ro UNIQUE (producator_id, produs_id);

--constrangeri de chei straine
ALTER TABLE orase_ro ADD CONSTRAINT fk_orase_regiuni_ro FOREIGN KEY (regiune_id) REFERENCES regiuni_ro(regiune_id);

ALTER TABLE adrese_ro ADD CONSTRAINT fk_adrese_clienti_ro FOREIGN KEY (client_id) REFERENCES clienti_ro(client_id);
ALTER TABLE adrese_ro ADD CONSTRAINT fk_adrese_orase_ro FOREIGN KEY (oras_id) REFERENCES orase_ro(oras_id);

ALTER TABLE locatii_ro ADD CONSTRAINT fk_locatii_orase_ro FOREIGN KEY (oras_id) REFERENCES orase_ro(oras_id);

ALTER TABLE magazine_ro ADD CONSTRAINT fk_magazine_locatii_ro FOREIGN KEY (locatie_id) REFERENCES locatii_ro(locatie_id);

ALTER TABLE producatori_magazine_ro ADD CONSTRAINT fk_pm_producatori_ro FOREIGN KEY (producator_id) REFERENCES producatori_ro(producator_id);
ALTER TABLE producatori_magazine_ro ADD CONSTRAINT fk_pm_magazine_ro FOREIGN KEY (magazin_id) REFERENCES magazine_ro(magazin_id);

ALTER TABLE producatori_produse_ro ADD CONSTRAINT fk_pp_producatori_ro FOREIGN KEY (producator_id) REFERENCES producatori_ro(producator_id);
ALTER TABLE producatori_produse_ro ADD CONSTRAINT fk_pp_produse_ro FOREIGN KEY (produs_id) REFERENCES produse_ro(produs_id);

ALTER TABLE produse_categorii_ro ADD CONSTRAINT fk_pc_produse_ro FOREIGN KEY (produs_id) REFERENCES produse_ro(produs_id);
ALTER TABLE produse_categorii_ro ADD CONSTRAINT fk_pc_categorii_ro FOREIGN KEY (categorie_id) REFERENCES categorii_ro(categorie_id);

ALTER TABLE resurse_ro ADD CONSTRAINT fk_resurse_produse_ro FOREIGN KEY (produs_id) REFERENCES produse_ro(produs_id);

ALTER TABLE comenzi_ro ADD CONSTRAINT fk_comenzi_clienti_ro FOREIGN KEY (client_id) REFERENCES clienti_ro(client_id);
ALTER TABLE comenzi_ro ADD CONSTRAINT fk_comenzi_oferte_ro FOREIGN KEY (oferta_id) REFERENCES oferte_ro(oferta_id);
ALTER TABLE comenzi_ro ADD CONSTRAINT fk_comenzi_magazine_ro FOREIGN KEY (magazin_id) REFERENCES magazine_ro(magazin_id);
ALTER TABLE comenzi_ro ADD CONSTRAINT fk_comenzi_livrari_ro FOREIGN KEY (livrare_id) REFERENCES livrari_ro(livrare_id);

ALTER TABLE plati_ro ADD CONSTRAINT fk_plati_comenzi_ro FOREIGN KEY (comanda_id) REFERENCES comenzi_ro(comanda_id);

ALTER TABLE facturi_ro ADD CONSTRAINT fk_facturi_comenzi_ro FOREIGN KEY (comanda_id) REFERENCES comenzi_ro(comanda_id);

ALTER TABLE produse_comenzi_ro ADD CONSTRAINT fk_pc_produse2_ro FOREIGN KEY (produs_id) REFERENCES produse_ro(produs_id);
ALTER TABLE produse_comenzi_ro ADD CONSTRAINT fk_pc_comenzi_ro FOREIGN KEY (comanda_id) REFERENCES comenzi_ro(comanda_id);
