--constrangeri de chei primare
ALTER TABLE regiuni_sp ADD CONSTRAINT pk_regiuni_sp PRIMARY KEY (regiune_id);

ALTER TABLE orase_sp ADD CONSTRAINT pk_orase_sp PRIMARY KEY (oras_id);

ALTER TABLE adrese_sp ADD CONSTRAINT pk_adrese_sp PRIMARY KEY (adresa_id);

ALTER TABLE clienti_sp ADD CONSTRAINT pk_clienti_sp PRIMARY KEY (client_id);

ALTER TABLE locatii_sp ADD CONSTRAINT pk_locatii_sp PRIMARY KEY (locatie_id);

ALTER TABLE magazine_sp ADD CONSTRAINT pk_magazine_sp PRIMARY KEY (magazin_id);

ALTER TABLE producatori_sp ADD CONSTRAINT pk_producatori_sp PRIMARY KEY (producator_id);

ALTER TABLE producatori_magazine_sp ADD CONSTRAINT pk_prod_mag_sp PRIMARY KEY (producatori_magazine_id);

ALTER TABLE produse_sp ADD CONSTRAINT pk_produse_sp PRIMARY KEY (produs_id);

ALTER TABLE producatori_produse_sp ADD CONSTRAINT pk_prod_prod_sp PRIMARY KEY (producatori_produse_id);

ALTER TABLE categorii_sp ADD CONSTRAINT pk_categorii_sp PRIMARY KEY (categorie_id);

ALTER TABLE produse_categorii_sp ADD CONSTRAINT pk_prod_cat_sp PRIMARY KEY (produse_categorii_id);

ALTER TABLE resurse_sp ADD CONSTRAINT pk_resurse_sp PRIMARY KEY (resursa_id);

ALTER TABLE livrari_sp ADD CONSTRAINT pk_livrari_sp PRIMARY KEY (livrare_id);

ALTER TABLE comenzi_sp ADD CONSTRAINT pk_comenzi_sp PRIMARY KEY (comanda_id);

ALTER TABLE plati_sp ADD CONSTRAINT pk_plati_sp PRIMARY KEY (plata_id);

ALTER TABLE facturi_sp ADD CONSTRAINT pk_facturi_sp PRIMARY KEY (factura_id);

ALTER TABLE oferte_sp ADD CONSTRAINT pk_oferte_sp PRIMARY KEY (oferta_id);

ALTER TABLE produse_comenzi_sp ADD CONSTRAINT pk_prod_com_sp PRIMARY KEY (produse_comenzi_id);

--constrangeri de unicitate
ALTER TABLE regiuni_sp ADD CONSTRAINT uq_regiuni_denumire_sp UNIQUE (denumire);
ALTER TABLE regiuni_sp ADD CONSTRAINT uq_regiuni_cod_sp UNIQUE (cod);

ALTER TABLE orase_sp ADD CONSTRAINT uq_orase_cod_sp UNIQUE (cod);
ALTER TABLE orase_sp ADD CONSTRAINT uq_orase_regiune_sp UNIQUE (denumire, regiune_id);

ALTER TABLE magazine_sp ADD CONSTRAINT uq_magazine_nume_sp UNIQUE (nume);

ALTER TABLE producatori_sp ADD CONSTRAINT uq_producatori_adresa_sp UNIQUE (adresa_productie);
ALTER TABLE producatori_sp ADD CONSTRAINT uq_producatori_nume_sp UNIQUE (nume);

ALTER TABLE categorii_sp ADD CONSTRAINT uq_categorii_nume_sp UNIQUE (nume);
ALTER TABLE categorii_sp ADD CONSTRAINT uq_categorii_cod_sp UNIQUE (cod);

ALTER TABLE clienti_sp ADD CONSTRAINT uq_clienti_email_sp UNIQUE (email);
ALTER TABLE clienti_sp ADD CONSTRAINT uq_clienti_username_sp UNIQUE (username);

ALTER TABLE oferte_sp ADD CONSTRAINT uq_oferte_titlu_sp UNIQUE (titlu);
ALTER TABLE oferte_sp ADD CONSTRAINT chk_perioada_oferta_sp CHECK (pana_la > incepand_cu);

ALTER TABLE livrari_sp ADD CONSTRAINT uq_livrari_metoda_sp UNIQUE (metoda);

ALTER TABLE produse_sp ADD CONSTRAINT chk_stoc_produse_sp CHECK (stoc >= 0);
ALTER TABLE produse_sp ADD CONSTRAINT chk_pret_produse_sp CHECK (pret > 0);

ALTER TABLE resurse_sp ADD CONSTRAINT uq_resurse_produs_sp UNIQUE (produs_id);

ALTER TABLE comenzi_sp ADD CONSTRAINT chk_status_comenzi_sp CHECK (status IN ('procesare', 'livrare', 'finalizata', 'anulata'));
ALTER TABLE comenzi_sp ADD CONSTRAINT chk_data_comenzi_sp CHECK (data_primire > data_procesare);

ALTER TABLE plati_sp ADD CONSTRAINT uq_plati_comanda_sp UNIQUE (comanda_id);
ALTER TABLE plati_sp ADD CONSTRAINT chk_plati_metoda_sp CHECK (metoda IN ('card', 'ramburs', 'transfer'));
ALTER TABLE plati_sp ADD CONSTRAINT chk_plati_status_sp CHECK (status IN (0, 1));

ALTER TABLE facturi_sp ADD CONSTRAINT uq_facturi_comanda_sp UNIQUE (comanda_id);
ALTER TABLE facturi_sp ADD CONSTRAINT chk_facturi_subtotal_sp CHECK (subtotal >= 0);
ALTER TABLE facturi_sp ADD CONSTRAINT chk_facturi_taxe_sp CHECK (taxe >= 0);
ALTER TABLE facturi_sp ADD CONSTRAINT chk_facturi_total_sp CHECK (total >= 0);
ALTER TABLE facturi_sp ADD CONSTRAINT chk_facturi_status_sp CHECK (status IN (0, 1));

ALTER TABLE produse_comenzi_sp ADD CONSTRAINT uq_produs_comanda_sp UNIQUE (produs_id, comanda_id);
ALTER TABLE produse_comenzi_sp ADD CONSTRAINT chk_cantitate_sp CHECK (cantitate > 0);

ALTER TABLE adrese_sp ADD CONSTRAINT uq_adresa_client_sp UNIQUE (client_id, strada, numarul, apartamentul);

ALTER TABLE locatii_sp ADD CONSTRAINT uq_locatii_sp UNIQUE (strada, numar, oras_id);

ALTER TABLE producatori_magazine_sp ADD CONSTRAINT uq_pm_sp UNIQUE (producator_id, magazin_id);

ALTER TABLE produse_categorii_sp ADD CONSTRAINT uq_pc_sp UNIQUE (produs_id, categorie_id);

ALTER TABLE producatori_produse_sp ADD CONSTRAINT uq_pp_sp UNIQUE (producator_id, produs_id);

--constrangeri de chei straine
ALTER TABLE orase_sp ADD CONSTRAINT fk_orase_regiuni_sp FOREIGN KEY (regiune_id) REFERENCES regiuni_sp(regiune_id);

ALTER TABLE adrese_sp ADD CONSTRAINT fk_adrese_clienti_sp FOREIGN KEY (client_id) REFERENCES clienti_sp(client_id);
ALTER TABLE adrese_sp ADD CONSTRAINT fk_adrese_orase_sp FOREIGN KEY (oras_id) REFERENCES orase_sp(oras_id);

ALTER TABLE locatii_sp ADD CONSTRAINT fk_locatii_orase_sp FOREIGN KEY (oras_id) REFERENCES orase_sp(oras_id);

ALTER TABLE magazine_sp ADD CONSTRAINT fk_magazine_locatii_sp FOREIGN KEY (locatie_id) REFERENCES locatii_sp(locatie_id);

ALTER TABLE producatori_magazine_sp ADD CONSTRAINT fk_pm_producatori_sp FOREIGN KEY (producator_id) REFERENCES producatori_sp(producator_id);
ALTER TABLE producatori_magazine_sp ADD CONSTRAINT fk_pm_magazine_sp FOREIGN KEY (magazin_id) REFERENCES magazine_sp(magazin_id);

ALTER TABLE producatori_produse_sp ADD CONSTRAINT fk_pp_producatori_sp FOREIGN KEY (producator_id) REFERENCES producatori_sp(producator_id);
ALTER TABLE producatori_produse_sp ADD CONSTRAINT fk_pp_produse_sp FOREIGN KEY (produs_id) REFERENCES produse_sp(produs_id);

ALTER TABLE produse_categorii_sp ADD CONSTRAINT fk_pc_produse_sp FOREIGN KEY (produs_id) REFERENCES produse_sp(produs_id);
ALTER TABLE produse_categorii_sp ADD CONSTRAINT fk_pc_categorii_sp FOREIGN KEY (categorie_id) REFERENCES categorii_sp(categorie_id);

ALTER TABLE resurse_sp ADD CONSTRAINT fk_resurse_produse_sp FOREIGN KEY (produs_id) REFERENCES produse_sp(produs_id);

ALTER TABLE comenzi_sp ADD CONSTRAINT fk_comenzi_clienti_sp FOREIGN KEY (client_id) REFERENCES clienti_sp(client_id);
ALTER TABLE comenzi_sp ADD CONSTRAINT fk_comenzi_oferte_sp FOREIGN KEY (oferta_id) REFERENCES oferte_sp(oferta_id);
ALTER TABLE comenzi_sp ADD CONSTRAINT fk_comenzi_magazine_sp FOREIGN KEY (magazin_id) REFERENCES magazine_sp(magazin_id);
ALTER TABLE comenzi_sp ADD CONSTRAINT fk_comenzi_livrari_sp FOREIGN KEY (livrare_id) REFERENCES livrari_sp(livrare_id);

ALTER TABLE plati_sp ADD CONSTRAINT fk_plati_comenzi_sp FOREIGN KEY (comanda_id) REFERENCES comenzi_sp(comanda_id);

ALTER TABLE facturi_sp ADD CONSTRAINT fk_facturi_comenzi_sp FOREIGN KEY (comanda_id) REFERENCES comenzi_sp(comanda_id);

ALTER TABLE produse_comenzi_sp ADD CONSTRAINT fk_pc_produse2_sp FOREIGN KEY (produs_id) REFERENCES produse_sp(produs_id);
ALTER TABLE produse_comenzi_sp ADD CONSTRAINT fk_pc_comenzi_sp FOREIGN KEY (comanda_id) REFERENCES comenzi_sp(comanda_id);
