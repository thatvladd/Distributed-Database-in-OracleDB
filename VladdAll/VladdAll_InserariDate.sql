-- 1. Înserare regiuni (rămâne la fel)
INSERT INTO regiuni (regiune_id, denumire, cod) VALUES (1, 'Romania', 'RO');
INSERT INTO regiuni (regiune_id, denumire, cod) VALUES (2, 'Spania', 'SP');

-- 2. Înserare orașe (rămâne la fel)
INSERT INTO orase (oras_id, regiune_id, denumire, cod) VALUES (1, 1, 'Bucuresti', 'B');
INSERT INTO orase (oras_id, regiune_id, denumire, cod) VALUES (2, 2, 'Madrid', 'M');

-- 3. Înserare locații (modificat - eliminăm magazin_id)
INSERT INTO locatii (locatie_id, oras_id, judet, strada, numar) 
VALUES (1, 1, 'Bucuresti', 'Strada Alexandrescu', 15);

INSERT INTO locatii (locatie_id, oras_id, judet, strada, numar) 
VALUES (2, 1, 'Bucuresti', 'Bulevardul Unirii', 42);

INSERT INTO locatii (locatie_id, oras_id, judet, strada, numar) 
VALUES (3, 2, 'Madrid', 'Calle de Alcalá', 78);

INSERT INTO locatii (locatie_id, oras_id, judet, strada, numar) 
VALUES (4, 2, 'Madrid', 'Gran Vía', 12);

-- 4. Înserare magazine (modificat - adăugăm locatie_id)
INSERT INTO magazine (magazin_id, locatie_id, nume, manager) VALUES (1, 1, 'Lidl', 'Popescu Ion');
INSERT INTO magazine (magazin_id, locatie_id, nume, manager) VALUES (2, 2, 'Kaufland', 'Ionescu Maria');
INSERT INTO magazine (magazin_id, locatie_id, nume, manager) VALUES (3, 3, 'Supermercato', 'Garcia Lopez');
INSERT INTO magazine (magazin_id, locatie_id, nume, manager) VALUES (4, 4, 'Mercato', 'Rodriguez Sanchez');

-- Inserare producători
INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (1, 'Str. Industrială 1, București', 'Parkside'); -- Unelte -> Lidl

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (2, 'Str. Băuturi 5, Ploiești', 'Pepsi'); -- Băuturi -> Kaufland

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (3, 'Str. Electronică 10, München', 'Bosch'); -- Unelte/Electronice -> Lidl

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (4, 'Str. Lactate 3, Cluj-Napoca', 'Heidi'); -- Lactate -> Supermercato

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (5, 'Str. Brânzeturi 7, Brașov', 'Hochland'); -- Brânzeturi -> Supermercato

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (6, 'Str. Snacks 2, Timișoara', 'Zuzu'); -- Snacks -> Mercato

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (7, 'Str. Silicon Valley 1, California', 'Apple'); -- Electronice -> Mercato

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (8, 'Str. Componente 8, Taipei', 'Asus'); -- Electronice -> Mercato

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (9, 'Str. Viticolă 4, Iași', 'Cotnari'); -- Vinuri -> Kaufland

INSERT INTO producatori (producator_id, adresa_productie, nume) 
VALUES (10, 'Str. Mezeluri 6, Sibiu', 'Sibianul'); -- Mezeluri -> Lidl

-- Asociere producători cu magazine (5 producători random per magazin)
-- Magazin 1 (Lidl București)
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (1, 1, 1); -- Parkside
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (2, 2, 1); -- Heidi
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (3, 3, 1); -- Hochland
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (4, 4, 1); -- Zuzu
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (5, 5, 1); -- Sibianul

-- Magazin 2 (Kaufland București)
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (6, 1, 2); -- Pepsi
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (7, 2, 2); -- Bosch
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (8, 3, 2); -- Apple
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (9, 4, 2); -- Asus
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (10, 5, 2); -- Cotnari

-- Magazin 3 (Supermercato Madrid)
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (11, 6, 3); -- Parkside
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (12, 7, 3); -- Pepsi
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (13, 8, 3); -- Heidi
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (14, 9, 3); -- Hochland
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (15, 10, 3); -- Zuzu

-- Magazin 4 (Mercato Madrid)
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (16, 6, 4); -- Bosch
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (17, 7, 4); -- Apple
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (18, 8, 4); -- Asus
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (19, 9, 4); -- Cotnari
INSERT INTO producatori_magazine (producatori_magazine_id, producator_id, magazin_id) VALUES (20, 10, 4); -- Sibianul

-- Inserare categorii de produse (bazate pe domeniile producătorilor)
INSERT INTO categorii (categorie_id, nume, cod) VALUES (1, 'Unelte electrice', 'UNT');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (2, 'Băuturi răcoritoare', 'BRC');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (3, 'Echipamente electronice', 'ELX');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (4, 'Produse lactate', 'LAC');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (5, 'Brânzeturi și unturi', 'BRU');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (6, 'Dulciuri și snacksuri', 'DNS');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (7, 'Băuturi alcoolice', 'BAL');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (8, 'Produse din carne', 'PDC');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (9, 'Componente IT', 'CIT');
INSERT INTO categorii (categorie_id, nume, cod) VALUES (10, 'Gadgeturi electronice', 'GEL');

-- Inserare produse pentru fiecare producător (5 produse per producător)
-- Parkside (ID 1)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (1, 'Bormașină Parkside 750W', 50, 2.5, 'kg', 249.99, 'Bormașină cu percuție, 750W, set 13 piese', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (2, 'Șlefuitor unghiular Parkside', 30, 3.2, 'kg', 179.99, 'Șlefuitor unghiular 1200W, diametru disc 125mm', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (3, 'Set chei Parkside 32 piese', 80, 1.8, 'kg', 129.99, 'Set chei pipe, soc, stea și fixe, crom-vanadiu', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (4, 'Polizor orbital Parkside', 25, 2.1, 'kg', 199.99, 'Polizor orbital 300W, viteza reglabilă', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (5, 'Mașină de tuns iarba Parkside', 15, 8.5, 'kg', 399.99, 'Mașină de tuns iarba 1200W, lățime 32cm', 36, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

-- Pepsi (ID 2)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (6, 'Pepsi 2L', 200, 2, 'litri', 7.99, 'Bautura racoritoare cu gust de cola', 12, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (7, 'Pepsi Max 330ml', 300, 0.33, 'litri', 3.49, 'Bautura racoritoare fara zahar', 12, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (8, 'Mirinda 2L', 180, 2, 'litri', 7.99, 'Bautura racoritoare cu gust de portocale', 12, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (9, '7UP 1.5L', 150, 1.5, 'litri', 6.99, 'Bautura racoritoare cu gust de lamaie', 12, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (10, 'Lipton Ice Tea 1L', 120, 1, 'litri', 8.99, 'Ceai rece cu gust de piersici', 9, TO_DATE('2024-09-30', 'YYYY-MM-DD'));

-- Bosch (ID 3)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (11, 'Bormașină Bosch Professional', 40, 1.8, 'kg', 599.99, 'Bormașină cu percuție 18V, set accesorii', 36, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (12, 'Ferăstrău circular Bosch', 20, 4.2, 'kg', 799.99, 'Ferăstrău circular 1400W, tăiere precisă', 36, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (13, 'Aspirator Bosch 2000W', 30, 5.5, 'kg', 499.99, 'Aspirator puternic cu filtru HEPA', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (14, 'Mașină de găurit Bosch', 35, 1.6, 'kg', 349.99, 'Mașină de găurit 650W, 13mm', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (15, 'Șlefuitor Bosch 750W', 25, 2.3, 'kg', 429.99, 'Șlefuitor orbital pentru suprafete mari', 24, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

-- Heidi (ID 4)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (16, 'Iaurt Heidi 500g', 300, 500, 'g', 6.99, 'Iaurt cremos cu 3.5% grasime', 7, TO_DATE('2024-06-30', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (17, 'Smântână Heidi 20%', 250, 250, 'g', 4.99, 'Smântână pentru gătit', 10, TO_DATE('2024-07-15', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (18, 'Lapte Heidi 1L', 200, 1, 'litri', 7.49, 'Lapte pasteurizat 3.5% grasime', 5, TO_DATE('2024-06-25', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (19, 'Brânză Heidi 200g', 180, 200, 'g', 8.99, 'Brânză topită cu gust natural', 30, TO_DATE('2024-08-30', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (20, 'Iaurt grecesc Heidi', 150, 150, 'g', 5.99, 'Iaurt grecesc cu 10% grasime', 7, TO_DATE('2024-06-30', 'YYYY-MM-DD'));

-- Hochland (ID 5)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (21, 'Brânză Hochland 200g', 220, 200, 'g', 9.99, 'Brânză topită felii', 30, TO_DATE('2024-08-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (22, 'Cremă de brânză Hochland', 180, 150, 'g', 8.49, 'Cremă de brânză pentru gătit', 30, TO_DATE('2024-08-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (23, 'Brânză pentru gratinat', 160, 250, 'g', 12.99, 'Brânză specială pentru gratinat', 30, TO_DATE('2024-08-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (24, 'Brânză cu ciuperci', 140, 200, 'g', 10.99, 'Brânză topită cu aromă de ciuperci', 30, TO_DATE('2024-08-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (25, 'Brânză cu șuncă', 120, 200, 'g', 11.99, 'Brânză topită cu bucăți de șuncă', 30, TO_DATE('2024-08-31', 'YYYY-MM-DD'));

-- Zuzu (ID 6)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (26, 'Bomboane Zuzu 200g', 300, 200, 'g', 6.99, 'Bomboane cu aromă de fructe', 12, TO_DATE('2025-01-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (27, 'Guma de mestecat Zuzu', 400, 30, 'g', 4.99, 'Gumă de mestecat cu multiple arome', 18, TO_DATE('2025-03-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (28, 'Dropsuri Zuzu mentol', 250, 100, 'g', 5.99, 'Dropsuri mentolate pentru gât', 12, TO_DATE('2025-01-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (29, 'Ciocolata Zuzu cu lapte', 200, 100, 'g', 7.99, 'Ciocolată cu lapte 30% cacao', 12, TO_DATE('2025-01-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (30, 'Biscuiți Zuzu cu ciocolată', 180, 250, 'g', 8.99, 'Biscuiți cu fulgi de ciocolată', 9, TO_DATE('2024-09-30', 'YYYY-MM-DD'));

-- Apple (ID 7)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (31, 'iPhone 15 Pro', 25, 0.187, 'kg', 4999.99, 'Smartphone premium cu ecran 6.1"', 24, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (32, 'MacBook Air M2', 15, 1.24, 'kg', 6499.99, 'Laptop ultraportabil 13.6", 8-core CPU', 36, TO_DATE('2027-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (33, 'Apple Watch Series 9', 30, 0.042, 'kg', 2499.99, 'Ceas inteligent cu ecran Retina', 24, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (34, 'iPad Air', 20, 0.461, 'kg', 3499.99, 'Tabletă 10.9", chip M1', 24, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (35, 'AirPods Pro (a 2-a generație)', 40, 0.056, 'kg', 1299.99, 'Căști wireless cu ANC', 12, TO_DATE('2025-12-31', 'YYYY-MM-DD'));

-- Asus (ID 8)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (36, 'Laptop Asus ROG Zephyrus', 18, 2.1, 'kg', 7999.99, 'Laptop gaming 15.6", RTX 4070', 24, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (37, 'Placă video Asus TUF 4080', 12, 1.8, 'kg', 5499.99, 'Placă video NVIDIA RTX 4080', 36, TO_DATE('2027-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (38, 'Monitor Asus 27" 4K', 25, 5.7, 'kg', 2499.99, 'Monitor IPS, HDR600, 144Hz', 36, TO_DATE('2027-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (39, 'Placa de baza Asus ROG', 30, 1.2, 'kg', 1299.99, 'Placă de bază AMD AM5, DDR5', 36, TO_DATE('2027-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (40, 'Router Asus WiFi 6', 35, 0.9, 'kg', 899.99, 'Router dual-band 6000Mbps', 24, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

-- Cotnari (ID 9)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (41, 'Vin Cotnari Grasă 750ml', 80, 0.75, 'litri', 29.99, 'Vin alb sec, 12.5% alc.', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (42, 'Vin Cotnari Fetească 750ml', 70, 0.75, 'litri', 24.99, 'Vin alb demi-sec, 11.5% alc.', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (43, 'Vin Cotnari Tămâioasă 750ml', 60, 0.75, 'litri', 34.99, 'Vin alb dulce, 13% alc.', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (44, 'Vin Cotnari Spumant Brut', 50, 0.75, 'litri', 39.99, 'Vin spumant brut, 12% alc.', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (45, 'Vin Cotnari Rose 750ml', 65, 0.75, 'litri', 27.99, 'Vin rose sec, 12% alc.', 60, TO_DATE('2026-12-31', 'YYYY-MM-DD'));

-- Sibianul (ID 10)
INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (46, 'Salam Sibianul 500g', 120, 0.5, 'kg', 24.99, 'Salam traditional ardelenesc', 30, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (47, 'Cârnați Sibianul 400g', 110, 0.4, 'kg', 19.99, 'Cârnați afumați cu condimente', 30, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (48, 'Șuncă Sibianul 300g', 90, 0.3, 'kg', 29.99, 'Șuncă premium afumată', 30, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (49, 'Pateu Sibianul 200g', 130, 0.2, 'kg', 12.99, 'Pateu de porc cu ciuperci', 30, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

INSERT INTO produse (produs_id, nume, stoc, gramaj, unitate_masura, pret, descriere, valabilitate, data_expirare) 
VALUES (50, 'Slănină Sibianul 250g', 80, 0.25, 'kg', 17.99, 'Slănină afumată cu sare', 30, TO_DATE('2024-12-31', 'YYYY-MM-DD'));

-- Asociere producători-produse (toate cele 5 produse pentru fiecare producător)
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (1, 1, 1);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (2, 1, 2);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (3, 1, 3);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (4, 1, 4);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (5, 1, 5);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (6, 2, 6);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (7, 2, 7);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (8, 2, 8);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (9, 2, 9);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (10, 2, 10);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (11, 3, 11);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (12, 3, 12);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (13, 3, 13);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (14, 3, 14);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (15, 3, 15);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (16, 4, 16);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (17, 4, 17);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (18, 4, 18);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (19, 4, 19);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (20, 4, 20);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (21, 5, 21);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (22, 5, 22);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (23, 5, 23);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (24, 5, 24);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (25, 5, 25);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (26, 6, 26);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (27, 6, 27);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (28, 6, 28);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (29, 6, 29);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (30, 6, 30);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (31, 7, 31);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (32, 7, 32);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (33, 7, 33);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (34, 7, 34);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (35, 7, 35);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (36, 8, 36);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (37, 8, 37);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (38, 8, 38);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (39, 8, 39);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (40, 8, 40);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (41, 9, 41);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (42, 9, 42);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (43, 9, 43);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (44, 9, 44);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (45, 9, 45);

INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (46, 10, 46);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (47, 10, 47);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (48, 10, 48);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (49, 10, 49);
INSERT INTO producatori_produse (producatori_produse_id, producator_id, produs_id) VALUES (50, 10, 50);

-- Asocieri produse - categorii 
-- Parkside (Unelte electrice)
INSERT INTO produse_categorii VALUES (1, 1, 1);
INSERT INTO produse_categorii VALUES (2, 2, 1);
INSERT INTO produse_categorii VALUES (3, 3, 1);
INSERT INTO produse_categorii VALUES (4, 4, 1);
INSERT INTO produse_categorii VALUES (5, 5, 1);

-- Pepsi (Băuturi răcoritoare)
INSERT INTO produse_categorii VALUES (6, 6, 2);
INSERT INTO produse_categorii VALUES (7, 7, 2);
INSERT INTO produse_categorii VALUES (8, 8, 2);
INSERT INTO produse_categorii VALUES (9, 9, 2);
INSERT INTO produse_categorii VALUES (10, 10, 2);

-- Bosch (Unelte electrice + Echipamente electronice)
INSERT INTO produse_categorii VALUES (11, 11, 1);
INSERT INTO produse_categorii VALUES (12, 11, 3);
INSERT INTO produse_categorii VALUES (13, 12, 1);
INSERT INTO produse_categorii VALUES (14, 13, 3);
INSERT INTO produse_categorii VALUES (15, 14, 1);
INSERT INTO produse_categorii VALUES (16, 15, 1);

-- Heidi (Produse lactate + Brânzeturi)
INSERT INTO produse_categorii VALUES (17, 16, 4);
INSERT INTO produse_categorii VALUES (18, 17, 4);
INSERT INTO produse_categorii VALUES (19, 18, 4);
INSERT INTO produse_categorii VALUES (20, 19, 5);
INSERT INTO produse_categorii VALUES (21, 20, 4);

-- Hochland (Brânzeturi și unturi)
INSERT INTO produse_categorii VALUES (22, 21, 5);
INSERT INTO produse_categorii VALUES (23, 22, 5);
INSERT INTO produse_categorii VALUES (24, 23, 5);
INSERT INTO produse_categorii VALUES (25, 24, 5);
INSERT INTO produse_categorii VALUES (26, 25, 5);

-- Zuzu (Dulciuri și snacksuri)
INSERT INTO produse_categorii VALUES (27, 26, 6);
INSERT INTO produse_categorii VALUES (28, 27, 6);
INSERT INTO produse_categorii VALUES (29, 28, 6);
INSERT INTO produse_categorii VALUES (30, 29, 6);
INSERT INTO produse_categorii VALUES (31, 30, 6);

-- Apple (Echipamente electronice + Gadgeturi)
INSERT INTO produse_categorii VALUES (32, 31, 3);
INSERT INTO produse_categorii VALUES (33, 31, 10);
INSERT INTO produse_categorii VALUES (34, 32, 3);
INSERT INTO produse_categorii VALUES (35, 33, 10);
INSERT INTO produse_categorii VALUES (36, 34, 3);
INSERT INTO produse_categorii VALUES (37, 35, 10);

-- Asus (Componente IT + Echipamente electronice)
INSERT INTO produse_categorii VALUES (38, 36, 3);
INSERT INTO produse_categorii VALUES (39, 36, 9);
INSERT INTO produse_categorii VALUES (40, 37, 9);
INSERT INTO produse_categorii VALUES (41, 38, 3);
INSERT INTO produse_categorii VALUES (42, 39, 9);
INSERT INTO produse_categorii VALUES (43, 40, 3);

-- Cotnari (Băuturi alcoolice)
INSERT INTO produse_categorii VALUES (44, 41, 7);
INSERT INTO produse_categorii VALUES (45, 42, 7);
INSERT INTO produse_categorii VALUES (46, 43, 7);
INSERT INTO produse_categorii VALUES (47, 44, 7);
INSERT INTO produse_categorii VALUES (48, 45, 7);

-- Sibianul (Produse din carne)
INSERT INTO produse_categorii VALUES (49, 46, 8);
INSERT INTO produse_categorii VALUES (50, 47, 8);
INSERT INTO produse_categorii VALUES (51, 48, 8);
INSERT INTO produse_categorii VALUES (52, 49, 8);
INSERT INTO produse_categorii VALUES (53, 50, 8);

--Inserari resurse
-- Resurse pentru produsele Parkside (1-5)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (1, 1, 'Bormașină Parkside', 'bormasina_parkside.jpg', 'bormasina_parkside.mp4', 'Imagini bormașină Parkside 750W');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (2, 2, 'Șlefuitor unghiular', 'slefuitor_parkside.jpg', 'slefuitor_parkside.mp4', 'Șlefuitor unghiular Parkside');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (3, 3, 'Set chei Parkside', 'set_chei_parkside.jpg', NULL, 'Set chei 32 piese');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (4, 4, 'Polizor orbital', 'polizor_parkside.jpg', 'polizor_parkside.mp4', 'Polizor orbital 300W');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (5, 5, 'Mașină tuns iarbă', 'masina_tuns_parkside.jpg', NULL, 'Mașină tuns iarbă 1200W');

-- Resurse pentru produsele Pepsi (6-10)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (6, 6, 'Pepsi 2L', 'pepsi_2l.jpg', NULL, 'Bautura racoritoare Pepsi');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (7, 7, 'Pepsi Max', 'pepsi_max.jpg', NULL, 'Pepsi Max 330ml');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (8, 8, 'Mirinda', 'mirinda.jpg', NULL, 'Mirinda portocale');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (9, 9, '7UP', '7up.jpg', NULL, '7UP bautura racoritoare');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (10, 10, 'Lipton Ice Tea', 'lipton_ice_tea.jpg', NULL, 'Ceai rece Lipton');

-- Resurse pentru produsele Bosch (11-15)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (11, 11, 'Bormașină Bosch', 'bormasina_bosch.jpg', 'bormasina_bosch.mp4', 'Bormașină profesională');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (12, 12, 'Ferăstrău Bosch', 'ferastrau_bosch.jpg', 'ferastrau_bosch.mp4', 'Ferăstrău circular');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (13, 13, 'Aspirator Bosch', 'aspirator_bosch.jpg', NULL, 'Aspirator puternic');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (14, 14, 'Mașină de găurit', 'masina_gaurit_bosch.jpg', NULL, 'Mașină de găurit 650W');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (15, 15, 'Șlefuitor Bosch', 'slefuitor_bosch.jpg', NULL, 'Șlefuitor orbital');

-- Resurse pentru produsele Heidi (16-20)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (16, 16, 'Iaurt Heidi', 'iaurt_heidi.jpg', NULL, 'Iaurt cremos 500g');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (17, 17, 'Smântână Heidi', 'smantana_heidi.jpg', NULL, 'Smântână 20%');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (18, 18, 'Lapte Heidi', 'lapte_heidi.jpg', NULL, 'Lapte 1L');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (19, 19, 'Brânză Heidi', 'branza_heidi.jpg', NULL, 'Brânză topită');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (20, 20, 'Iaurt grecesc', 'iaurt_grecesc.jpg', NULL, 'Iaurt grecesc Heidi');

-- Resurse pentru produsele Hochland (21-25)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (21, 21, 'Brânză Hochland', 'branza_hochland.jpg', NULL, 'Brânză topită felii');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (22, 22, 'Cremă brânză', 'crema_branza.jpg', NULL, 'Cremă de brânză');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (23, 23, 'Brânză gratinat', 'branza_gratinat.jpg', NULL, 'Brânză pentru gratinat');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (24, 24, 'Brânză ciuperci', 'branza_ciuperci.jpg', NULL, 'Brânză cu aromă de ciuperci');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (25, 25, 'Brânză șuncă', 'branza_sunca.jpg', NULL, 'Brânză cu bucăți de șuncă');

-- Resurse pentru produsele Zuzu (26-30)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (26, 26, 'Bomboane Zuzu', 'bomboane_zuzu.jpg', NULL, 'Bomboane cu fructe');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (27, 27, 'Gumă Zuzu', 'guma_zuzu.jpg', NULL, 'Gumă de mestecat');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (28, 28, 'Dropsuri mentol', 'dropsuri_mentol.jpg', NULL, 'Dropsuri mentolate');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (29, 29, 'Ciocolată Zuzu', 'ciocolata_zuzu.jpg', NULL, 'Ciocolată cu lapte');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (30, 30, 'Biscuiți Zuzu', 'biscuiti_zuzu.jpg', NULL, 'Biscuiți cu ciocolată');

-- Resurse pentru produsele Apple (31-35)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (31, 31, 'iPhone 15 Pro', 'iphone_15_pro.jpg', 'iphone_15_pro.mp4', 'Smartphone premium');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (32, 32, 'MacBook Air', 'macbook_air.jpg', 'macbook_air.mp4', 'Laptop ultraportabil');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (33, 33, 'Apple Watch', 'apple_watch.jpg', 'apple_watch.mp4', 'Ceas inteligent');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (34, 34, 'iPad Air', 'ipad_air.jpg', 'ipad_air.mp4', 'Tabletă performantă');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (35, 35, 'AirPods Pro', 'airpods_pro.jpg', 'airpods_pro.mp4', 'Căști wireless');

-- Resurse pentru produsele Asus (36-40)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (36, 36, 'Laptop Asus ROG', 'laptop_asus_rog.jpg', 'laptop_asus_rog.mp4', 'Laptop gaming');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (37, 37, 'Placă video Asus', 'placa_video_asus.jpg', 'placa_video_asus.mp4', 'Placă video performantă');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (38, 38, 'Monitor Asus', 'monitor_asus.jpg', NULL, 'Monitor 4K');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (39, 39, 'Placă de bază', 'placa_baza_asus.jpg', NULL, 'Placă de bază AMD');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (40, 40, 'Router Asus', 'router_asus.jpg', NULL, 'Router WiFi 6');

-- Resurse pentru produsele Cotnari (41-45)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (41, 41, 'Vin Cotnari Grasă', 'vin_cotnari_grasa.jpg', NULL, 'Vin alb sec');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (42, 42, 'Vin Cotnari Fetească', 'vin_cotnari_feteasca.jpg', NULL, 'Vin alb demi-sec');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (43, 43, 'Vin Cotnari Tămâioasă', 'vin_cotnari_tamioasa.jpg', NULL, 'Vin alb dulce');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (44, 44, 'Vin spumant Cotnari', 'vin_spumant_cotnari.jpg', NULL, 'Vin spumant brut');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (45, 45, 'Vin Cotnari Rose', 'vin_cotnari_rose.jpg', NULL, 'Vin rose sec');

-- Resurse pentru produsele Sibianul (46-50)
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (46, 46, 'Salam Sibianul', 'salam_sibianul.jpg', NULL, 'Salam ardelenesc');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (47, 47, 'Cârnați Sibianul', 'carnati_sibianul.jpg', NULL, 'Cârnați afumați');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (48, 48, 'Șuncă Sibianul', 'sunca_sibianul.jpg', NULL, 'Șuncă premium');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (49, 49, 'Pateu Sibianul', 'pateu_sibianul.jpg', NULL, 'Pateu de porc');
INSERT INTO resurse (resursa_id, produs_id, nume, imagine, videoclip, descriere) VALUES (50, 50, 'Slănină Sibianul', 'slanina_sibianul.jpg', NULL, 'Slănină afumată');

-- Inserari Clienti si Adrese
-- Clienti pentru Lidl Bucuresti (Magazin ID 1)
INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (1, 'Popescu Ion', TO_DATE('1985-03-15', 'YYYY-MM-DD'), 'popescu.ion@gmail.com', 'pion85', 'parola123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (1, 1, 1, 'Strada Victoriei', 10, 5, 'A', 12);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (2, 'Ionescu Maria', TO_DATE('1990-07-22', 'YYYY-MM-DD'), 'maria.ionescu@yahoo.com', 'mione90', 'mypass123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (2, 2, 1, 'Bulevardul Unirii', 25, 10, 'B', 34);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (3, 'Radulescu Andrei', TO_DATE('1978-11-05', 'YYYY-MM-DD'), 'andrei.r@gmail.com', 'andrei78', 'pass1234', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (3, 3, 1, 'Strada Lipscani', 8, NULL, NULL, NULL);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (4, 'Dumitrescu Elena', TO_DATE('1995-02-18', 'YYYY-MM-DD'), 'elena.d@yahoo.com', 'edumit95', 'elena123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (4, 4, 1, 'Calea Dorobanti', 45, 3, 'C', 7);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (5, 'Stanescu Mihai', TO_DATE('1982-09-30', 'YYYY-MM-DD'), 'mihai.s@gmail.com', 'mstanescu82', 'mihai123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (5, 5, 1, 'Strada Mihai Eminescu', 12, 7, 'D', 15);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (6, 'Georgescu Ana', TO_DATE('1992-04-25', 'YYYY-MM-DD'), 'ana.g@yahoo.com', 'ageorgescu92', 'ana12345', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (6, 6, 1, 'Bulevardul Magheru', 30, 12, 'A', 22);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (7, 'Constantin Vlad', TO_DATE('1988-12-10', 'YYYY-MM-DD'), 'vlad.c@gmail.com', 'vconstantin88', 'vladpass', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (7, 7, 1, 'Strada Stirbei Voda', 5, NULL, NULL, NULL);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (8, 'Popa Cristina', TO_DATE('1993-06-08', 'YYYY-MM-DD'), 'cristina.p@yahoo.com', 'cpopa93', 'cristi123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (8, 8, 1, 'Strada Romana', 18, 4, 'B', 9);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (9, 'Florescu Adrian', TO_DATE('1980-01-20', 'YYYY-MM-DD'), 'adrian.f@gmail.com', 'aflorescu80', 'adrian123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (9, 9, 1, 'Strada Banul Manta', 22, 6, 'C', 11);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (10, 'Munteanu Diana', TO_DATE('1991-08-15', 'YYYY-MM-DD'), 'diana.m@yahoo.com', 'dmunteanu91', 'diana123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (10, 10, 1, 'Strada Dionisie Lupu', 7, 8, 'A', 5);

-- Clienti pentru Kaufland Bucuresti (Magazin ID 2)
INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (11, 'Marinescu Bogdan', TO_DATE('1987-05-12', 'YYYY-MM-DD'), 'bogdan.m@gmail.com', 'bmarinescu87', 'bogdan123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (11, 11, 1, 'Strada Mihail Kogalniceanu', 14, 2, 'A', 3);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (12, 'Dobre Alina', TO_DATE('1994-03-28', 'YYYY-MM-DD'), 'alina.d@yahoo.com', 'adobre94', 'alina123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (12, 12, 1, 'Strada Pictor Verona', 3, 9, 'B', 17);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (13, 'Neagu Cristian', TO_DATE('1975-10-17', 'YYYY-MM-DD'), 'cristian.n@gmail.com', 'cneagu75', 'cristi123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (13, 13, 1, 'Bulevardul Dacia', 40, 11, 'C', 21);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (14, 'Tudor Andreea', TO_DATE('1989-07-03', 'YYYY-MM-DD'), 'andreea.t@yahoo.com', 'atudor89', 'andreea123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (14, 14, 1, 'Strada Jules Michelet', 6, NULL, NULL, NULL);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (15, 'Sandu Radu', TO_DATE('1983-02-14', 'YYYY-MM-DD'), 'radu.s@gmail.com', 'rsandu83', 'radu1234', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (15, 15, 1, 'Strada Doctor Lister', 9, 5, 'A', 8);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (16, 'Olteanu Gabriela', TO_DATE('1996-09-22', 'YYYY-MM-DD'), 'gabriela.o@yahoo.com', 'golteanu96', 'gabriela123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (16, 16, 1, 'Strada Maior Coravu', 17, 3, 'B', 12);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (17, 'Ilie Stefan', TO_DATE('1981-04-05', 'YYYY-MM-DD'), 'stefan.i@gmail.com', 'silie81', 'stefan123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (17, 17, 1, 'Strada Lirei', 21, 7, 'C', 14);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (18, 'Gheorghe Laura', TO_DATE('1990-11-30', 'YYYY-MM-DD'), 'laura.g@yahoo.com', 'lgheorghe90', 'laura123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (18, 18, 1, 'Strada Mihai Bravu', 33, 10, 'D', 19);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (19, 'Barbu Alexandru', TO_DATE('1979-08-19', 'YYYY-MM-DD'), 'alexandru.b@gmail.com', 'abarbu79', 'alex1234', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (19, 19, 1, 'Strada Matei Basarab', 12, 4, 'A', 6);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (20, 'Stoica Irina', TO_DATE('1992-12-25', 'YYYY-MM-DD'), 'irina.s@yahoo.com', 'istoica92', 'irina123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (20, 20, 1, 'Strada Sfintii Voievozi', 5, 8, 'B', 10);

-- Clienti pentru Supermercato Madrid (Magazin ID 3)
INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (21, 'Garcia Fernandez Juan', TO_DATE('1986-06-18', 'YYYY-MM-DD'), 'juan.garcia@gmail.com', 'jgarcia86', 'juan1234', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (21, 21, 2, 'Calle de Alcala', 120, 3, 'A', 4);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (22, 'Rodriguez Lopez Maria', TO_DATE('1993-01-22', 'YYYY-MM-DD'), 'maria.rodriguez@yahoo.com', 'mrodriguez93', 'maria123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (22, 22, 2, 'Calle Gran Via', 45, 7, 'B', 12);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (23, 'Martinez Sanchez Carlos', TO_DATE('1980-09-15', 'YYYY-MM-DD'), 'carlos.martinez@gmail.com', 'cmartinez80', 'carlos123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (23, 23, 2, 'Calle de Serrano', 28, NULL, NULL, NULL);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (24, 'Hernandez Gomez Ana', TO_DATE('1995-04-30', 'YYYY-MM-DD'), 'ana.hernandez@yahoo.com', 'ahernandez95', 'ana12345', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (24, 24, 2, 'Calle de Preciados', 15, 5, 'C', 8);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (25, 'Lopez Perez David', TO_DATE('1988-11-12', 'YYYY-MM-DD'), 'david.lopez@gmail.com', 'dlopez88', 'david123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (25, 25, 2, 'Calle de Atocha', 37, 9, 'D', 15);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (26, 'Gonzalez Ruiz Laura', TO_DATE('1991-07-05', 'YYYY-MM-DD'), 'laura.gonzalez@yahoo.com', 'lgonzalez91', 'laura123', 'F');
INSERT INTO adrese(adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (26, 26, 2, 'Calle Mayor', 22, 2, 'A', 3);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (27, 'Sanchez Martin Pablo', TO_DATE('1983-02-28', 'YYYY-MM-DD'), 'pablo.sanchez@gmail.com', 'psanchez83', 'pablo123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (27, 27, 2, 'Calle de Toledo', 14, 6, 'B', 9);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (28, 'Diaz Jimenez Sara', TO_DATE('1994-10-10', 'YYYY-MM-DD'), 'sara.diaz@yahoo.com', 'sdiaz94', 'sara1234', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (28, 28, 2, 'Calle de Fuencarral', 33, 10, 'C', 17);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (29, 'Moreno Alvarez Javier', TO_DATE('1979-03-17', 'YYYY-MM-DD'), 'javier.moreno@gmail.com', 'jmoreno79', 'javier123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (29, 29, 2, 'Calle de Hortaleza', 19, 4, 'D', 6);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (30, 'Alonso Romero Carmen', TO_DATE('1987-12-24', 'YYYY-MM-DD'), 'carmen.alonso@yahoo.com', 'calonso87', 'carmen123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (30, 30, 2, 'Calle de Claudio Coello', 8, 8, 'A', 11);

-- Clienti pentru Mercato Madrid (Magazin ID 4)
INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (31, 'Torres Gil Antonio', TO_DATE('1985-08-07', 'YYYY-MM-DD'), 'antonio.torres@gmail.com', 'atorres85', 'antonio123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (31, 31, 2, 'Calle de Goya', 42, 3, 'B', 5);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (32, 'Vazquez Cruz Isabel', TO_DATE('1992-05-19', 'YYYY-MM-DD'), 'isabel.vazquez@yahoo.com', 'ivazquez92', 'isabel123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (32, 32, 2, 'Calle de Velazquez', 27, 7, 'C', 13);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (33, 'Ramos Molina Francisco', TO_DATE('1981-01-31', 'YYYY-MM-DD'), 'francisco.ramos@gmail.com', 'framos81', 'fran1234', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (33, 33, 2, 'Calle de Ortega y Gasset', 15, NULL, NULL, NULL);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (34, 'Gil Serrano Elena', TO_DATE('1996-09-14', 'YYYY-MM-DD'), 'elena.gil@yahoo.com', 'egil96', 'elena123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (34, 34, 2, 'Calle de Lagasca', 23, 5, 'D', 7);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (35, 'Navarro Blanco Miguel', TO_DATE('1989-04-26', 'YYYY-MM-DD'), 'miguel.navarro@gmail.com', 'mnavarro89', 'miguel123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (35, 35, 2, 'Calle de Serrano', 56, 9, 'A', 16);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (36, 'Morales Suarez Patricia', TO_DATE('1993-11-08', 'YYYY-MM-DD'), 'patricia.morales@yahoo.com', 'pmorales93', 'patricia123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (36, 36, 2, 'Calle de Almirante', 11, 2, 'B', 4);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (37, 'Ortega Delgado Jorge', TO_DATE('1984-06-21', 'YYYY-MM-DD'), 'jorge.ortega@gmail.com', 'jortega84', 'jorge123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (37, 37, 2, 'Calle de O"Donnell', 32, 6, 'C', 10);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (38, 'Castro Marquez Ana', TO_DATE('1990-02-03', 'YYYY-MM-DD'), 'ana.castro@yahoo.com', 'acastro90', 'ana12345', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (38, 38, 2, 'Calle de Bravo Murillo', 19, 10, 'D', 18);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (39, 'Rubio Herrera Daniel', TO_DATE('1978-07-12', 'YYYY-MM-DD'), 'daniel.rubio@gmail.com', 'drubio78', 'daniel123', 'M');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (39, 39, 2, 'Calle de Princesa', 25, 4, 'A', 8);

INSERT INTO clienti (client_id, nume, data_nastere, email, username, parola, gen) 
VALUES (40, 'Molina Castro Lucia', TO_DATE('1987-12-29', 'YYYY-MM-DD'), 'lucia.molina@yahoo.com', 'lmolina87', 'lucia123', 'F');
INSERT INTO adrese (adresa_id, client_id, oras_id, strada, numarul, blocul, scara, apartamentul)
VALUES (40, 40, 2, 'Calle de Bailen', 7, 8, 'B', 12);

-- Oferte pentru magazine
INSERT INTO oferte (oferta_id, titlu, procent_reducere, descriere, incepand_cu, pana_la, dupa_suma_de) 
VALUES (1, 'Reducere 5%', 5, 'Reducere pentru comenzi peste 100 lei', TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), 100);

INSERT INTO oferte (oferta_id, titlu, procent_reducere, descriere, incepand_cu, pana_la, dupa_suma_de)
VALUES (2, 'Reducere 10%', 10, 'Reducere pentru comenzi peste 250 lei', TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), 250);

INSERT INTO oferte (oferta_id, titlu, procent_reducere, descriere, incepand_cu, pana_la, dupa_suma_de)
VALUES (3, 'Reducere 15%', 15, 'Reducere pentru comenzi peste 500 lei', TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), 500);

-- Metode de livrare
INSERT INTO livrari (livrare_id, metoda, taxa, status) VALUES (1, 'Curier', 15, 1);
INSERT INTO livrari (livrare_id, metoda, taxa, status) VALUES (2, 'Ridicare personala', 0, 1);
INSERT INTO livrari (livrare_id, metoda, taxa, status) VALUES (3, 'Livrare standard', 10, 1);

-- Comenzi pentru fiecare client (2 comenzi per client)
-- Comanda 1 pentru Client 1
INSERT INTO comenzi (comanda_id, client_id, oferta_id, magazin_id, livrare_id, status, data_procesare, data_primire)
VALUES (1, 1, 1, 1, 1, 'finalizata', TO_TIMESTAMP('2024-03-10 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-12 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi (factura_id, comanda_id, adresa_facturare, adresa_livrare, subtotal, taxe, total, status)
VALUES (1, 1, 'Strada Victoriei 10, Bloc 5, Scara A, Ap. 12, Bucuresti', 'Strada Victoriei 10, Bloc 5, Scara A, Ap. 12, Bucuresti', 150, 15, 165, 1);

INSERT INTO plati (plata_id, comanda_id, metoda, status)
VALUES (1, 1, 'card', 1);

-- Comanda 2 pentru Client 1
INSERT INTO comenzi VALUES (2, 1, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-05 11:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-06 16:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (2, 2, 'Strada Victoriei 10, Bloc 5, Scara A, Ap. 12, Bucuresti', 'Strada Victoriei 10, Bloc 5, Scara A, Ap. 12, Bucuresti', 80, 0, 80, 1);

INSERT INTO plati VALUES (2, 2, 'ramburs', 1);

-- Comanda 1 pentru Client 2
INSERT INTO comenzi VALUES (3, 2, 2, 1, 3, 'finalizata', TO_TIMESTAMP('2024-03-15 14:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-18 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (3, 3, 'Bulevardul Unirii 25, Bloc 10, Scara B, Ap. 34, Bucuresti', 'Bulevardul Unirii 25, Bloc 10, Scara B, Ap. 34, Bucuresti', 300, 10, 310, 1);

INSERT INTO plati VALUES (3, 3, 'card', 1);

-- Comanda 2 pentru Client 2
INSERT INTO comenzi VALUES (4, 2, NULL, 1, 2, 'procesare', TO_TIMESTAMP('2024-05-01 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-02 18:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (4, 4, 'Bulevardul Unirii 25, Bloc 10, Scara B, Ap. 34, Bucuresti', 'Bulevardul Unirii 25, Bloc 10, Scara B, Ap. 34, Bucuresti', 70, 0, 70, 0);

INSERT INTO plati VALUES (4, 4, 'ramburs', 0);

-- Comanda 1 pentru Client 3
INSERT INTO comenzi VALUES (5, 3, 3, 1, 1, 'finalizata', TO_TIMESTAMP('2024-02-20 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-22 11:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (5, 5, 'Strada Lipscani 8, Bucuresti', 'Strada Lipscani 8, Bucuresti', 600, 15, 615, 1);

INSERT INTO plati VALUES (5, 5, 'card', 1);

-- Comanda 2 pentru Client 3
INSERT INTO comenzi VALUES (6, 3, 1, 1, 3, 'livrare', TO_TIMESTAMP('2024-05-10 13:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-13 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (6, 6, 'Strada Lipscani 8, Bucuresti', 'Strada Lipscani 8, Bucuresti', 120, 10, 130, 1);

INSERT INTO plati VALUES (6, 6, 'card', 1);

-- Comanda 1 pentru Client 4
INSERT INTO comenzi VALUES (7, 4, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-02 17:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (7, 7, 'Calea Dorobanti 45, Bloc 3, Scara C, Ap. 7, Bucuresti', 'Calea Dorobanti 45, Bloc 3, Scara C, Ap. 7, Bucuresti', 90, 0, 90, 1);

INSERT INTO plati VALUES (7, 7, 'ramburs', 1);

-- Comanda 2 pentru Client 4
INSERT INTO comenzi VALUES (8, 4, 2, 1, 1, 'procesare', TO_TIMESTAMP('2024-05-12 15:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (8, 8, 'Calea Dorobanti 45, Bloc 3, Scara C, Ap. 7, Bucuresti', 'Calea Dorobanti 45, Bloc 3, Scara C, Ap. 7, Bucuresti', 280, 15, 295, 0);

INSERT INTO plati VALUES (8, 8, 'card', 0);

-- Comanda 1 pentru Client 5
INSERT INTO comenzi VALUES (9, 5, 1, 1, 3, 'finalizata', TO_TIMESTAMP('2024-03-25 11:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-28 13:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (9, 9, 'Strada Mihai Eminescu 12, Bloc 7, Scara D, Ap. 15, Bucuresti', 'Strada Mihai Eminescu 12, Bloc 7, Scara D, Ap. 15, Bucuresti', 110, 10, 120, 1);

INSERT INTO plati VALUES (9, 9, 'card', 1);

-- Comanda 2 pentru Client 5
INSERT INTO comenzi VALUES (10, 5, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-18 14:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (10, 10, 'Strada Mihai Eminescu 12, Bloc 7, Scara D, Ap. 15, Bucuresti', 'Strada Mihai Eminescu 12, Bloc 7, Scara D, Ap. 15, Bucuresti', 60, 0, 60, 1);

INSERT INTO plati VALUES (10, 10, 'ramburs', 1);

-- Comanda 1 pentru Client 6
INSERT INTO comenzi VALUES (11, 6, 3, 1, 1, 'finalizata', TO_TIMESTAMP('2024-02-15 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-17 16:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (11, 11, 'Bulevardul Magheru 30, Bloc 12, Scara A, Ap. 22, Bucuresti', 'Bulevardul Magheru 30, Bloc 12, Scara A, Ap. 22, Bucuresti', 550, 15, 565, 1);

INSERT INTO plati VALUES (11, 11, 'card', 1);

-- Comanda 2 pentru Client 6
INSERT INTO comenzi VALUES (12, 6, 2, 1, 3, 'livrare', TO_TIMESTAMP('2024-05-05 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-08 11:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (12, 12, 'Bulevardul Magheru 30, Bloc 12, Scara A, Ap. 22, Bucuresti', 'Bulevardul Magheru 30, Bloc 12, Scara A, Ap. 22, Bucuresti', 270, 10, 280, 1);

INSERT INTO plati VALUES (12, 12, 'card', 1);

-- Comanda 1 pentru Client 7
INSERT INTO comenzi VALUES (13, 7, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-10 13:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-11 10:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (13, 13, 'Strada Stirbei Voda 5, Bucuresti', 'Strada Stirbei Voda 5, Bucuresti', 85, 0, 85, 1);

INSERT INTO plati VALUES (13, 13, 'ramburs', 1);

-- Comanda 2 pentru Client 7
INSERT INTO comenzi VALUES (14, 7, 1, 1, 1, 'procesare', TO_TIMESTAMP('2024-05-15 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-18 14:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (14, 14, 'Strada Stirbei Voda 5, Bucuresti', 'Strada Stirbei Voda 5, Bucuresti', 130, 15, 145, 0);

INSERT INTO plati VALUES (14, 14, 'card', 0);

-- Comanda 1 pentru Client 8
INSERT INTO comenzi VALUES (15, 8, 2, 1, 3, 'finalizata', TO_TIMESTAMP('2024-03-20 14:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-23 12:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (15, 15, 'Strada Romana 18, Bloc 4, Scara B, Ap. 9, Bucuresti', 'Strada Romana 18, Bloc 4, Scara B, Ap. 9, Bucuresti', 260, 10, 270, 1);

INSERT INTO plati VALUES (15, 15, 'card', 1);

-- Comanda 2 pentru Client 8
INSERT INTO comenzi VALUES (16, 8, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-22 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-23 17:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (16, 16, 'Strada Romana 18, Bloc 4, Scara B, Ap. 9, Bucuresti', 'Strada Romana 18, Bloc 4, Scara B, Ap. 9, Bucuresti', 75, 0, 75, 1);

INSERT INTO plati VALUES (16, 16, 'ramburs', 1);

-- Comanda 1 pentru Client 9
INSERT INTO comenzi VALUES (17, 9, 3, 1, 1, 'finalizata', TO_TIMESTAMP('2024-02-28 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-02 15:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (17, 17, 'Strada Banul Manta 22, Bloc 6, Scara C, Ap. 11, Bucuresti', 'Strada Banul Manta 22, Bloc 6, Scara C, Ap. 11, Bucuresti', 580, 15, 595, 1);

INSERT INTO plati VALUES (17, 17, 'card', 1);

-- Comanda 2 pentru Client 9
INSERT INTO comenzi VALUES (18, 9, 1, 1, 3, 'livrare', TO_TIMESTAMP('2024-05-08 15:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-11 10:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (18, 18, 'Strada Banul Manta 22, Bloc 6, Scara C, Ap. 11, Bucuresti', 'Strada Banul Manta 22, Bloc 6, Scara C, Ap. 11, Bucuresti', 140, 10, 150, 1);

INSERT INTO plati VALUES (18, 18, 'card', 1);

-- Comanda 1 pentru Client 10
INSERT INTO comenzi VALUES (19, 10, NULL, 1, 2, 'finalizata', TO_TIMESTAMP('2024-04-15 12:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-16 18:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (19, 19, 'Strada Dionisie Lupu 7, Bloc 8, Scara A, Ap. 5, Bucuresti', 'Strada Dionisie Lupu 7, Bloc 8, Scara A, Ap. 5, Bucuresti', 95, 0, 95, 1);

INSERT INTO plati VALUES (19, 19, 'ramburs', 1);

-- Comanda 2 pentru Client 10
INSERT INTO comenzi VALUES (20, 10, 2, 1, 1, 'procesare', TO_TIMESTAMP('2024-05-18 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-21 13:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (20, 20, 'Strada Dionisie Lupu 7, Bloc 8, Scara A, Ap. 5, Bucuresti', 'Strada Dionisie Lupu 7, Bloc 8, Scara A, Ap. 5, Bucuresti', 290, 15, 305, 0);

INSERT INTO plati VALUES (20, 20, 'card', 0);

-- Comanda 1 pentru Client 11 (Kaufland)
INSERT INTO comenzi VALUES (21, 11, 1, 2, 3, 'finalizata', TO_TIMESTAMP('2024-03-12 10:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-15 12:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (21, 21, 'Strada Mihail Kogalniceanu 14, Bloc 2, Scara A, Ap. 3, Bucuresti', 'Strada Mihail Kogalniceanu 14, Bloc 2, Scara A, Ap. 3, Bucuresti', 120, 10, 130, 1);

INSERT INTO plati VALUES (21, 21, 'card', 1);

-- Comanda 2 pentru Client 11
INSERT INTO comenzi VALUES (22, 11, NULL, 2, 2, 'finalizata', TO_TIMESTAMP('2024-04-20 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-21 11:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (22, 22, 'Strada Mihail Kogalniceanu 14, Bloc 2, Scara A, Ap. 3, Bucuresti', 'Strada Mihail Kogalniceanu 14, Bloc 2, Scara A, Ap. 3, Bucuresti', 65, 0, 65, 1);

INSERT INTO plati VALUES (22, 22, 'ramburs', 1);

-- Comanda 1 pentru Client 12
INSERT INTO comenzi VALUES (23, 12, 2, 2, 1, 'finalizata', TO_TIMESTAMP('2024-03-18 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-20 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (23, 23, 'Strada Pictor Verona 3, Bloc 9, Scara B, Ap. 17, Bucuresti', 'Strada Pictor Verona 3, Bloc 9, Scara B, Ap. 17, Bucuresti', 280, 15, 295, 1);

INSERT INTO plati VALUES (23, 23, 'card', 1);

-- Comanda 2 pentru Client 12
INSERT INTO comenzi VALUES (24, 12, NULL, 2, 3, 'procesare', TO_TIMESTAMP('2024-05-10 15:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-13 10:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (24, 24, 'Strada Pictor Verona 3, Bloc 9, Scara B, Ap. 17, Bucuresti', 'Strada Pictor Verona 3, Bloc 9, Scara B, Ap. 17, Bucuresti', 90, 10, 100, 0);

INSERT INTO plati VALUES (24, 24, 'card', 0);

-- Comanda 1 pentru Client 13
INSERT INTO comenzi VALUES (25, 13, 3, 2, 2, 'finalizata', TO_TIMESTAMP('2024-02-25 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-26 14:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (25, 25, 'Bulevardul Dacia 40, Bloc 11, Scara C, Ap. 21, Bucuresti', 'Bulevardul Dacia 40, Bloc 11, Scara C, Ap. 21, Bucuresti', 620, 0, 620, 1);

INSERT INTO plati VALUES (25, 25, 'ramburs', 1);

-- Comanda 2 pentru Client 13
INSERT INTO comenzi VALUES (26, 13, 1, 2, 1, 'livrare', TO_TIMESTAMP('2024-05-05 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-08 17:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (26, 26, 'Bulevardul Dacia 40, Bloc 11, Scara C, Ap. 21, Bucuresti', 'Bulevardul Dacia 40, Bloc 11, Scara C, Ap. 21, Bucuresti', 130, 15, 145, 1);

INSERT INTO plati VALUES (26, 26, 'card', 1);

-- Comanda 1 pentru Client 14
INSERT INTO comenzi VALUES (27, 14, NULL, 2, 3, 'finalizata', TO_TIMESTAMP('2024-04-05 16:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-08 11:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (27, 27, 'Strada Jules Michelet 6, Bucuresti', 'Strada Jules Michelet 6, Bucuresti', 85, 10, 95, 1);

INSERT INTO plati VALUES (27, 27, 'card', 1);

-- Comanda 2 pentru Client 14
INSERT INTO comenzi VALUES (28, 14, 2, 2, 2, 'procesare', TO_TIMESTAMP('2024-05-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-16 18:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (28, 28, 'Strada Jules Michelet 6, Bucuresti', 'Strada Jules Michelet 6, Bucuresti', 270, 0, 270, 0);

INSERT INTO plati VALUES (28, 28, 'ramburs', 0);

-- Comanda 1 pentru Client 15
INSERT INTO comenzi VALUES (29, 15, 1, 2, 1, 'finalizata', TO_TIMESTAMP('2024-03-22 14:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-25 12:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (29, 29, 'Strada Doctor Lister 9, Bloc 5, Scara A, Ap. 8, Bucuresti', 'Strada Doctor Lister 9, Bloc 5, Scara A, Ap. 8, Bucuresti', 140, 15, 155, 1);

INSERT INTO plati VALUES (29, 29, 'card', 1);

-- Comanda 2 pentru Client 15
INSERT INTO comenzi VALUES (30, 15, NULL, 2, 3, 'finalizata', TO_TIMESTAMP('2024-04-18 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-21 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (30, 30, 'Strada Doctor Lister 9, Bloc 5, Scara A, Ap. 8, Bucuresti', 'Strada Doctor Lister 9, Bloc 5, Scara A, Ap. 8, Bucuresti', 95, 10, 105, 1);

INSERT INTO plati VALUES (30, 30, 'card', 1);

-- Comanda 1 pentru Client 16
INSERT INTO comenzi VALUES (31, 16, 2, 2, 2, 'finalizata', TO_TIMESTAMP('2024-03-05 10:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-06 17:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (31, 31, 'Strada Maior Coravu 17, Bloc 3, Scara B, Ap. 12, Bucuresti', 'Strada Maior Coravu 17, Bloc 3, Scara B, Ap. 12, Bucuresti', 260, 0, 260, 1);

INSERT INTO plati VALUES (31, 31, 'ramburs', 1);

-- Comanda 2 pentru Client 16
INSERT INTO comenzi VALUES (32, 16, NULL, 2, 1, 'livrare', TO_TIMESTAMP('2024-05-12 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-15 14:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (32, 32, 'Strada Maior Coravu 17, Bloc 3, Scara B, Ap. 12, Bucuresti', 'Strada Maior Coravu 17, Bloc 3, Scara B, Ap. 12, Bucuresti', 110, 15, 125, 1);

INSERT INTO plati VALUES (32, 32, 'card', 1);

-- Comanda 1 pentru Client 17
INSERT INTO comenzi VALUES (33, 17, 3, 2, 3, 'finalizata', TO_TIMESTAMP('2024-02-15 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-18 11:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (33, 33, 'Strada Lirei 21, Bloc 7, Scara C, Ap. 14, Bucuresti', 'Strada Lirei 21, Bloc 7, Scara C, Ap. 14, Bucuresti', 590, 10, 600, 1);

INSERT INTO plati VALUES (33, 33, 'card', 1);

-- Comanda 2 pentru Client 17
INSERT INTO comenzi VALUES (34, 17, 1, 2, 2, 'procesare', TO_TIMESTAMP('2024-05-08 09:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-09 16:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (34, 34, 'Strada Lirei 21, Bloc 7, Scara C, Ap. 14, Bucuresti', 'Strada Lirei 21, Bloc 7, Scara C, Ap. 14, Bucuresti', 120, 0, 120, 0);

INSERT INTO plati VALUES (34, 34, 'ramburs', 0);

-- Comanda 1 pentru Client 18
INSERT INTO comenzi VALUES (35, 18, NULL, 2, 1, 'finalizata', TO_TIMESTAMP('2024-04-10 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-13 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (35, 35, 'Strada Mihai Bravu 33, Bloc 10, Scara D, Ap. 19, Bucuresti', 'Strada Mihai Bravu 33, Bloc 10, Scara D, Ap. 19, Bucuresti', 80, 15, 95, 1);

INSERT INTO plati VALUES (35, 35, 'card', 1);

-- Comanda 2 pentru Client 18
INSERT INTO comenzi VALUES (36, 18, 2, 2, 3, 'finalizata', TO_TIMESTAMP('2024-05-01 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-04 10:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (36, 36, 'Strada Mihai Bravu 33, Bloc 10, Scara D, Ap. 19, Bucuresti', 'Strada Mihai Bravu 33, Bloc 10, Scara D, Ap. 19, Bucuresti', 290, 10, 300, 1);

INSERT INTO plati VALUES (36, 36, 'card', 1);

-- Comanda 1 pentru Client 19
INSERT INTO comenzi VALUES (37, 19, 1, 2, 2, 'finalizata', TO_TIMESTAMP('2024-03-28 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-29 17:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (37, 37, 'Strada Matei Basarab 12, Bloc 4, Scara A, Ap. 6, Bucuresti', 'Strada Matei Basarab 12, Bloc 4, Scara A, Ap. 6, Bucuresti', 130, 0, 130, 1);

INSERT INTO plati VALUES (37, 37, 'ramburs', 1);

-- Comanda 2 pentru Client 19
INSERT INTO comenzi VALUES (38, 19, NULL, 2, 1, 'livrare', TO_TIMESTAMP('2024-05-18 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-21 12:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (38, 38, 'Strada Matei Basarab 12, Bloc 4, Scara A, Ap. 6, Bucuresti', 'Strada Matei Basarab 12, Bloc 4, Scara A, Ap. 6, Bucuresti', 70, 15, 85, 1);

INSERT INTO plati VALUES (38, 38, 'card', 1);

-- Comanda 1 pentru Client 20
INSERT INTO comenzi VALUES (39, 20, 2, 2, 3, 'finalizata', TO_TIMESTAMP('2024-03-15 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-18 11:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (39, 39, 'Strada Sfintii Voievozi 5, Bloc 8, Scara B, Ap. 10, Bucuresti', 'Strada Sfintii Voievozi 5, Bloc 8, Scara B, Ap. 10, Bucuresti', 270, 10, 280, 1);

INSERT INTO plati VALUES (39, 39, 'card', 1);

-- Comanda 2 pentru Client 20
INSERT INTO comenzi VALUES (40, 20, NULL, 2, 2, 'procesare', TO_TIMESTAMP('2024-05-10 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-11 18:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (40, 40, 'Strada Sfintii Voievozi 5, Bloc 8, Scara B, Ap. 10, Bucuresti', 'Strada Sfintii Voievozi 5, Bloc 8, Scara B, Ap. 10, Bucuresti', 85, 0, 85, 0);

INSERT INTO plati VALUES (40, 40, 'ramburs', 0);

-- Comanda 1 pentru Client 21 (Supermercato Madrid)
INSERT INTO comenzi VALUES (41, 21, 1, 3, 1, 'finalizata', TO_TIMESTAMP('2024-03-10 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-12 14:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (41, 41, 'Calle de Alcala 120, Bloque 3, Escalera A, Piso 4, Madrid', 'Calle de Alcala 120, Bloque 3, Escalera A, Piso 4, Madrid', 150, 15, 165, 1);

INSERT INTO plati VALUES (41, 41, 'card', 1);

-- Comanda 2 pentru Client 21
INSERT INTO comenzi VALUES (42, 21, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-05 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-06 17:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (42, 42, 'Calle de Alcala 120, Bloque 3, Escalera A, Piso 4, Madrid', 'Calle de Alcala 120, Bloque 3, Escalera A, Piso 4, Madrid', 80, 0, 80, 1);

INSERT INTO plati VALUES (42, 42, 'ramburs', 1);

-- Comanda 1 pentru Client 22
INSERT INTO comenzi VALUES (43, 22, 2, 3, 3, 'finalizata', TO_TIMESTAMP('2024-03-15 14:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-18 12:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (43, 43, 'Calle Gran Via 45, Bloque 7, Escalera B, Piso 12, Madrid', 'Calle Gran Via 45, Bloque 7, Escalera B, Piso 12, Madrid', 300, 10, 310, 1);

INSERT INTO plati VALUES (43, 43, 'card', 1);

-- Comanda 2 pentru Client 22
INSERT INTO comenzi VALUES (44, 22, NULL, 3, 2, 'procesare', TO_TIMESTAMP('2024-05-01 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-02 18:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (44, 44, 'Calle Gran Via 45, Bloque 7, Escalera B, Piso 12, Madrid', 'Calle Gran Via 45, Bloque 7, Escalera B, Piso 12, Madrid', 70, 0, 70, 0);

INSERT INTO plati VALUES (44, 44, 'ramburs', 0);

-- Comanda 1 pentru Client 23
INSERT INTO comenzi VALUES (45, 23, 3, 3, 1, 'finalizata', TO_TIMESTAMP('2024-02-20 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-22 11:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (45, 45, 'Calle de Serrano 28, Madrid', 'Calle de Serrano 28, Madrid', 600, 15, 615, 1);

INSERT INTO plati VALUES (45, 45, 'card', 1);

-- Comanda 2 pentru Client 23
INSERT INTO comenzi VALUES (46, 23, 1, 3, 3, 'livrare', TO_TIMESTAMP('2024-05-10 13:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-13 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (46, 46, 'Calle de Serrano 28, Madrid', 'Calle de Serrano 28, Madrid', 120, 10, 130, 1);

INSERT INTO plati VALUES (46, 46, 'card', 1);

-- Comanda 1 pentru Client 24
INSERT INTO comenzi VALUES (47, 24, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-02 17:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (47, 47, 'Calle de Preciados 15, Bloque 5, Escalera C, Piso 8, Madrid', 'Calle de Preciados 15, Bloque 5, Escalera C, Piso 8, Madrid', 90, 0, 90, 1);

INSERT INTO plati VALUES (47, 47, 'ramburs', 1);

-- Comanda 2 pentru Client 24
INSERT INTO comenzi VALUES (48, 24, 2, 3, 1, 'procesare', TO_TIMESTAMP('2024-05-12 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-15 14:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (48, 48, 'Calle de Preciados 15, Bloque 5, Escalera C, Piso 8, Madrid', 'Calle de Preciados 15, Bloque 5, Escalera C, Piso 8, Madrid', 280, 15, 295, 0);

INSERT INTO plati VALUES (48, 48, 'card', 0);

-- Comanda 1 pentru Client 25
INSERT INTO comenzi VALUES (49, 25, 1, 3, 3, 'finalizata', TO_TIMESTAMP('2024-03-25 11:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-28 13:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (49, 49, 'Calle de Atocha 37, Bloque 9, Escalera D, Piso 15, Madrid', 'Calle de Atocha 37, Bloque 9, Escalera D, Piso 15, Madrid', 110, 10, 120, 1);

INSERT INTO plati VALUES (49, 49, 'card', 1);

-- Comanda 2 pentru Client 25
INSERT INTO comenzi VALUES (50, 25, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-18 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-19 12:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (50, 50, 'Calle de Atocha 37, Bloque 9, Escalera D, Piso 15, Madrid', 'Calle de Atocha 37, Bloque 9, Escalera D, Piso 15, Madrid', 60, 0, 60, 1);

INSERT INTO plati VALUES (50, 50, 'ramburs', 1);

-- Comanda 1 pentru Client 26
INSERT INTO comenzi VALUES (51, 26, 3, 3, 1, 'finalizata', TO_TIMESTAMP('2024-02-15 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-17 16:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (51, 51, 'Calle Mayor 22, Bloque 2, Escalera A, Piso 3, Madrid', 'Calle Mayor 22, Bloque 2, Escalera A, Piso 3, Madrid', 550, 15, 565, 1);

INSERT INTO plati VALUES (51, 51, 'card', 1);

-- Comanda 2 pentru Client 26
INSERT INTO comenzi VALUES (52, 26, 2, 3, 3, 'livrare', TO_TIMESTAMP('2024-05-05 16:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-08 11:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (52, 52, 'Calle Mayor 22, Bloque 2, Escalera A, Piso 3, Madrid', 'Calle Mayor 22, Bloque 2, Escalera A, Piso 3, Madrid', 270, 10, 280, 1);

INSERT INTO plati VALUES (52, 52, 'card', 1);

-- Comanda 1 pentru Client 27
INSERT INTO comenzi VALUES (53, 27, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-10 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-11 10:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (53, 53, 'Calle de Toledo 14, Bloque 6, Escalera B, Piso 9, Madrid', 'Calle de Toledo 14, Bloque 6, Escalera B, Piso 9, Madrid', 85, 0, 85, 1);

INSERT INTO plati VALUES (53, 53, 'ramburs', 1);

-- Comanda 2 pentru Client 27
INSERT INTO comenzi VALUES (54, 27, 1, 3, 1, 'procesare', TO_TIMESTAMP('2024-05-15 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-18 14:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (54, 54, 'Calle de Toledo 14, Bloque 6, Escalera B, Piso 9, Madrid', 'Calle de Toledo 14, Bloque 6, Escalera B, Piso 9, Madrid', 130, 15, 145, 0);

INSERT INTO plati VALUES (54, 54, 'card', 0);

-- Comanda 1 pentru Client 28
INSERT INTO comenzi VALUES (55, 28, 2, 3, 3, 'finalizata', TO_TIMESTAMP('2024-03-20 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-23 12:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (55, 55, 'Calle de Fuencarral 33, Bloque 10, Escalera C, Piso 17, Madrid', 'Calle de Fuencarral 33, Bloque 10, Escalera C, Piso 17, Madrid', 260, 10, 270, 1);

INSERT INTO plati VALUES (55, 55, 'card', 1);

-- Comanda 2 pentru Client 28
INSERT INTO comenzi VALUES (56, 28, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-22 11:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-23 17:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (56, 56, 'Calle de Fuencarral 33, Bloque 10, Escalera C, Piso 17, Madrid', 'Calle de Fuencarral 33, Bloque 10, Escalera C, Piso 17, Madrid', 75, 0, 75, 1);

INSERT INTO plati VALUES (56, 56, 'ramburs', 1);

-- Comanda 1 pentru Client 29
INSERT INTO comenzi VALUES (57, 29, 3, 3, 1, 'finalizata', TO_TIMESTAMP('2024-02-28 10:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-02 15:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (57, 57, 'Calle de Hortaleza 19, Bloque 4, Escalera D, Piso 6, Madrid', 'Calle de Hortaleza 19, Bloque 4, Escalera D, Piso 6, Madrid', 580, 15, 595, 1);

INSERT INTO plati VALUES (57, 57, 'card', 1);

-- Comanda 2 pentru Client 29
INSERT INTO comenzi VALUES (58, 29, 1, 3, 3, 'livrare', TO_TIMESTAMP('2024-05-08 15:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-11 10:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (58, 58, 'Calle de Hortaleza 19, Bloque 4, Escalera D, Piso 6, Madrid', 'Calle de Hortaleza 19, Bloque 4, Escalera D, Piso 6, Madrid', 140, 10, 150, 1);

INSERT INTO plati VALUES (58, 58, 'card', 1);

-- Comanda 1 pentru Client 30
INSERT INTO comenzi VALUES (59, 30, NULL, 3, 2, 'finalizata', TO_TIMESTAMP('2024-04-15 12:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-16 18:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (59, 59, 'Calle de Claudio Coello 8, Bloque 8, Escalera A, Piso 11, Madrid', 'Calle de Claudio Coello 8, Bloque 8, Escalera A, Piso 11, Madrid', 95, 0, 95, 1);

INSERT INTO plati VALUES (59, 59, 'ramburs', 1);

-- Comanda 2 pentru Client 30
INSERT INTO comenzi VALUES (60, 30, 2, 3, 1, 'procesare', TO_TIMESTAMP('2024-05-18 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-21 13:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (60, 60, 'Calle de Claudio Coello 8, Bloque 8, Escalera A, Piso 11, Madrid', 'Calle de Claudio Coello 8, Bloque 8, Escalera A, Piso 11, Madrid', 290, 15, 305, 0);

INSERT INTO plati VALUES (60, 60, 'card', 0);

-- Comanda 1 pentru Client 31 (Mercato Madrid)
INSERT INTO comenzi VALUES (61, 31, 1, 4, 3, 'finalizata', TO_TIMESTAMP('2024-03-12 10:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-15 12:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (61, 61, 'Calle de Goya 42, Bloque 3, Escalera B, Piso 5, Madrid', 'Calle de Goya 42, Bloque 3, Escalera B, Piso 5, Madrid', 120, 10, 130, 1);

INSERT INTO plati VALUES (61, 61, 'card', 1);

-- Comanda 2 pentru Client 31
INSERT INTO comenzi VALUES (62, 31, NULL, 4, 2, 'finalizata', TO_TIMESTAMP('2024-04-20 14:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-21 11:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (62, 62, 'Calle de Goya 42, Bloque 3, Escalera B, Piso 5, Madrid', 'Calle de Goya 42, Bloque 3, Escalera B, Piso 5, Madrid', 65, 0, 65, 1);

INSERT INTO plati VALUES (62, 62, 'ramburs', 1);

-- Comanda 1 pentru Client 32
INSERT INTO comenzi VALUES (63, 32, 2, 4, 1, 'finalizata', TO_TIMESTAMP('2024-03-18 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-20 16:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (63, 63, 'Calle de Velazquez 27, Bloque 7, Escalera C, Piso 13, Madrid', 'Calle de Velazquez 27, Bloque 7, Escalera C, Piso 13, Madrid', 280, 15, 295, 1);

INSERT INTO plati VALUES (63, 63, 'card', 1);

-- Comanda 2 pentru Client 32
INSERT INTO comenzi VALUES (64, 32, NULL, 4, 3, 'procesare', TO_TIMESTAMP('2024-05-10 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-13 10:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (64, 64, 'Calle de Velazquez 27, Bloque 7, Escalera C, Piso 13, Madrid', 'Calle de Velazquez 27, Bloque 7, Escalera C, Piso 13, Madrid', 90, 10, 100, 0);

INSERT INTO plati VALUES (64, 64, 'card', 0);

-- Comanda 1 pentru Client 33
INSERT INTO comenzi VALUES (65, 33, 3, 4, 2, 'finalizata', TO_TIMESTAMP('2024-02-25 09:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-26 14:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (65, 65, 'Calle de Ortega y Gasset 15, Madrid', 'Calle de Ortega y Gasset 15, Madrid', 620, 0, 620, 1);

INSERT INTO plati VALUES (65, 65, 'ramburs', 1);

-- Comanda 2 pentru Client 33
INSERT INTO comenzi VALUES (66, 33, 1, 4, 1, 'livrare', TO_TIMESTAMP('2024-05-05 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-08 17:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (66, 66, 'Calle de Ortega y Gasset 15, Madrid', 'Calle de Ortega y Gasset 15, Madrid', 130, 15, 145, 1);

INSERT INTO plati VALUES (66, 66, 'card', 1);

-- Comanda 1 pentru Client 34
INSERT INTO comenzi VALUES (67, 34, NULL, 4, 3, 'finalizata', TO_TIMESTAMP('2024-04-05 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-08 11:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (67, 67, 'Calle de Lagasca 23, Bloque 5, Escalera D, Piso 7, Madrid', 'Calle de Lagasca 23, Bloque 5, Escalera D, Piso 7, Madrid', 85, 10, 95, 1);

INSERT INTO plati VALUES (67, 67, 'card', 1);

-- Comanda 2 pentru Client 34
INSERT INTO comenzi VALUES (68, 34, 2, 4, 2, 'procesare', TO_TIMESTAMP('2024-05-15 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-16 18:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (68, 68, 'Calle de Lagasca 23, Bloque 5, Escalera D, Piso 7, Madrid', 'Calle de Lagasca 23, Bloque 5, Escalera D, Piso 7, Madrid', 270, 0, 270, 0);

INSERT INTO plati VALUES (68, 68, 'ramburs', 0);

-- Comanda 1 pentru Client 35
INSERT INTO comenzi VALUES (69, 35, 1, 4, 1, 'finalizata', TO_TIMESTAMP('2024-03-22 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-25 12:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (69, 69, 'Calle de Serrano 56, Bloque 9, Escalera A, Piso 16, Madrid', 'Calle de Serrano 56, Bloque 9, Escalera A, Piso 16, Madrid', 140, 15, 155, 1);

INSERT INTO plati VALUES (69, 69, 'card', 1);

-- Comanda 2 pentru Client 35
INSERT INTO comenzi VALUES (70, 35, NULL, 4, 3, 'finalizata', TO_TIMESTAMP('2024-04-18 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-21 10:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (70, 70, 'Calle de Serrano 56, Bloque 9, Escalera A, Piso 16, Madrid', 'Calle de Serrano 56, Bloque 9, Escalera A, Piso 16, Madrid', 95, 10, 105, 1);

INSERT INTO plati VALUES (70, 70, 'card', 1);

-- Comanda 1 pentru Client 36
INSERT INTO comenzi VALUES (71, 36, 2, 4, 2, 'finalizata', TO_TIMESTAMP('2024-03-05 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-06 17:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (71, 71, 'Calle de Almirante 11, Bloque 2, Escalera B, Piso 4, Madrid', 'Calle de Almirante 11, Bloque 2, Escalera B, Piso 4, Madrid', 260, 0, 260, 1);

INSERT INTO plati VALUES (71, 71, 'ramburs', 1);

-- Comanda 2 pentru Client 36
INSERT INTO comenzi VALUES (72, 36, NULL, 4, 1, 'livrare', TO_TIMESTAMP('2024-05-12 15:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-15 14:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (72, 72, 'Calle de Almirante 11, Bloque 2, Escalera B, Piso 4, Madrid', 'Calle de Almirante 11, Bloque 2, Escalera B, Piso 4, Madrid', 110, 15, 125, 1);

INSERT INTO plati VALUES (72, 72, 'card', 1);

-- Comanda 1 pentru Client 37
INSERT INTO comenzi VALUES (73, 37, 3, 4, 3, 'finalizata', TO_TIMESTAMP('2024-02-15 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-18 11:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (73, 73, 'Calle de ODonnell 32, Bloque 6, Escalera C, Piso 10, Madrid', 'Calle de ODonnell 32, Bloque 6, Escalera C, Piso 10, Madrid', 590, 10, 600, 1);

INSERT INTO plati VALUES (73, 73, 'card', 1);

-- Comanda 2 pentru Client 37
INSERT INTO comenzi VALUES (74, 37, 1, 4, 2, 'procesare', TO_TIMESTAMP('2024-05-08 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-09 16:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (74, 74, 'Calle de ODonnell 32, Bloque 6, Escalera C, Piso 10, Madrid', 'Calle de ODonnell 32, Bloque 6, Escalera C, Piso 10, Madrid', 120, 0, 120, 0);

INSERT INTO plati VALUES (74, 74, 'ramburs', 0);

-- Comanda 1 pentru Client 38
INSERT INTO comenzi VALUES (75, 38, NULL, 4, 1, 'finalizata', TO_TIMESTAMP('2024-04-10 16:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-13 13:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (75, 75, 'Calle de Bravo Murillo 19, Bloque 10, Escalera D, Piso 18, Madrid', 'Calle de Bravo Murillo 19, Bloque 10, Escalera D, Piso 18, Madrid', 80, 15, 95, 1);

INSERT INTO plati VALUES (75, 75, 'card', 1);

-- Comanda 2 pentru Client 38
INSERT INTO comenzi VALUES (76, 38, 2, 4, 3, 'finalizata', TO_TIMESTAMP('2024-05-01 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-04 10:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (76, 76, 'Calle de Bravo Murillo 19, Bloque 10, Escalera D, Piso 18, Madrid', 'Calle de Bravo Murillo 19, Bloque 10, Escalera D, Piso 18, Madrid', 290, 10, 300, 1);

INSERT INTO plati VALUES (76, 76, 'card', 1);

-- Comanda 1 pentru Client 39
INSERT INTO comenzi VALUES (77, 39, 1, 4, 2, 'finalizata', TO_TIMESTAMP('2024-03-28 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-29 17:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (77, 77, 'Calle de Princesa 25, Bloque 4, Escalera A, Piso 8, Madrid', 'Calle de Princesa 25, Bloque 4, Escalera A, Piso 8, Madrid', 130, 0, 130, 1);

INSERT INTO plati VALUES (77, 77, 'ramburs', 1);

-- Comanda 2 pentru Client 39
INSERT INTO comenzi VALUES (78, 39, NULL, 4, 1, 'livrare', TO_TIMESTAMP('2024-05-18 14:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-21 12:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (78, 78, 'Calle de Princesa 25, Bloque 4, Escalera A, Piso 8, Madrid', 'Calle de Princesa 25, Bloque 4, Escalera A, Piso 8, Madrid', 70, 15, 85, 1);

INSERT INTO plati VALUES (78, 78, 'card', 1);

-- Comanda 1 pentru Client 40
INSERT INTO comenzi VALUES (79, 40, 2, 4, 3, 'finalizata', TO_TIMESTAMP('2024-03-15 15:45:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-18 11:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (79, 79, 'Calle de Bailen 7, Bloque 8, Escalera B, Piso 12, Madrid', 'Calle de Bailen 7, Bloque 8, Escalera B, Piso 12, Madrid', 270, 10, 280, 1);

INSERT INTO plati VALUES (79, 79, 'card', 1);

-- Comanda 2 pentru Client 40
INSERT INTO comenzi VALUES (80, 40, NULL, 4, 2, 'procesare', TO_TIMESTAMP('2024-05-10 09:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-11 18:45:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO facturi VALUES (80, 80, 'Calle de Bailen 7, Bloque 8, Escalera B, Piso 12, Madrid', 'Calle de Bailen 7, Bloque 8, Escalera B, Piso 12, Madrid', 85, 0, 85, 0);

INSERT INTO plati VALUES (80, 80, 'ramburs', 0);

-- Inserare produse in comenzi (2-5 produse per comanda)
-- Comanda 1 (Client 1)
INSERT INTO produse_comenzi (produse_comenzi_id, produs_id, comanda_id, cantitate) VALUES (1, 1, 1, 1);
INSERT INTO produse_comenzi VALUES (2, 16, 1, 2);
INSERT INTO produse_comenzi VALUES (3, 21, 1, 3);

-- Comanda 2 (Client 1)
INSERT INTO produse_comenzi VALUES (4, 6, 2, 5);
INSERT INTO produse_comenzi VALUES (5, 26, 2, 2);

-- Comanda 3 (Client 2)
INSERT INTO produse_comenzi VALUES (6, 11, 3, 1);
INSERT INTO produse_comenzi VALUES (7, 31, 3, 1);
INSERT INTO produse_comenzi VALUES (8, 36, 3, 1);

-- Comanda 4 (Client 2)
INSERT INTO produse_comenzi VALUES (9, 17, 4, 3);
INSERT INTO produse_comenzi VALUES (10, 22, 4, 2);

-- Comanda 5 (Client 3)
INSERT INTO produse_comenzi VALUES (11, 2, 5, 2);
INSERT INTO produse_comenzi VALUES (12, 12, 5, 1);
INSERT INTO produse_comenzi VALUES (13, 41, 5, 4);
INSERT INTO produse_comenzi VALUES (14, 46, 5, 2);

-- Comanda 6 (Client 3)
INSERT INTO produse_comenzi VALUES (15, 7, 6, 6);
INSERT INTO produse_comenzi VALUES (16, 27, 6, 3);

-- Comanda 7 (Client 4)
INSERT INTO produse_comenzi VALUES (17, 3, 7, 1);
INSERT INTO produse_comenzi VALUES (18, 18, 7, 4);
INSERT INTO produse_comenzi VALUES (19, 23, 7, 2);

-- Comanda 8 (Client 4)
INSERT INTO produse_comenzi VALUES (20, 32, 8, 1);
INSERT INTO produse_comenzi VALUES (21, 37, 8, 1);

-- Comanda 9 (Client 5)
INSERT INTO produse_comenzi VALUES (22, 8, 9, 4);
INSERT INTO produse_comenzi VALUES (23, 19, 9, 2);
INSERT INTO produse_comenzi VALUES (24, 42, 9, 3);

-- Comanda 10 (Client 5)
INSERT INTO produse_comenzi VALUES (25, 28, 10, 5);

-- Comanda 11 (Client 6)
INSERT INTO produse_comenzi VALUES (26, 4, 11, 1);
INSERT INTO produse_comenzi VALUES (27, 13, 11, 1);
INSERT INTO produse_comenzi VALUES (28, 24, 11, 3);
INSERT INTO produse_comenzi VALUES (29, 33, 11, 1);
INSERT INTO produse_comenzi VALUES (30, 47, 11, 2);

-- Comanda 12 (Client 6)
INSERT INTO produse_comenzi VALUES (31, 9, 12, 3);
INSERT INTO produse_comenzi VALUES (32, 29, 12, 2);

-- Comanda 13 (Client 7)
INSERT INTO produse_comenzi VALUES (33, 5, 13, 1);
INSERT INTO produse_comenzi VALUES (34, 20, 13, 3);
INSERT INTO produse_comenzi VALUES (35, 25, 13, 2);

-- Comanda 14 (Client 7)
INSERT INTO produse_comenzi VALUES (36, 34, 14, 1);
INSERT INTO produse_comenzi VALUES (37, 38, 14, 1);

-- Comanda 15 (Client 8)
INSERT INTO produse_comenzi VALUES (38, 10, 15, 2);
INSERT INTO produse_comenzi VALUES (39, 14, 15, 1);
INSERT INTO produse_comenzi VALUES (40, 43, 15, 2);
INSERT INTO produse_comenzi VALUES (41, 48, 15, 1);

-- Comanda 16 (Client 8)
INSERT INTO produse_comenzi VALUES (42, 30, 16, 3);

-- Comanda 17 (Client 9)
INSERT INTO produse_comenzi VALUES (43, 15, 17, 1);
INSERT INTO produse_comenzi VALUES (44, 35, 17, 1);
INSERT INTO produse_comenzi VALUES (45, 44, 17, 2);
INSERT INTO produse_comenzi VALUES (46, 49, 17, 1);

-- Comanda 18 (Client 9)
INSERT INTO produse_comenzi VALUES (47, 39, 18, 1);
INSERT INTO produse_comenzi VALUES (48, 40, 18, 1);

-- Comanda 19 (Client 10)
INSERT INTO produse_comenzi VALUES (49, 45, 19, 2);
INSERT INTO produse_comenzi VALUES (50, 50, 19, 1);

-- Comanda 20 (Client 10)
INSERT INTO produse_comenzi VALUES (51, 1, 20, 1);
INSERT INTO produse_comenzi VALUES (52, 6, 20, 3);
INSERT INTO produse_comenzi VALUES (53, 11, 20, 1);

-- Comanda 21 (Client 11)
INSERT INTO produse_comenzi VALUES (54, 16, 21, 2);
INSERT INTO produse_comenzi VALUES (55, 21, 21, 2);
INSERT INTO produse_comenzi VALUES (56, 26, 21, 1);

-- Comanda 22 (Client 11)
INSERT INTO produse_comenzi VALUES (57, 31, 22, 1);
INSERT INTO produse_comenzi VALUES (58, 36, 22, 1);

-- Comanda 23 (Client 12)
INSERT INTO produse_comenzi VALUES (59, 2, 23, 1);
INSERT INTO produse_comenzi VALUES (60, 7, 23, 4);
INSERT INTO produse_comenzi VALUES (61, 12, 23, 1);
INSERT INTO produse_comenzi VALUES (62, 41, 23, 2);

-- Comanda 24 (Client 12)
INSERT INTO produse_comenzi VALUES (63, 17, 24, 3);
INSERT INTO produse_comenzi VALUES (64, 22, 24, 1);

-- Comanda 25 (Client 13)
INSERT INTO produse_comenzi VALUES (65, 3, 25, 1);
INSERT INTO produse_comenzi VALUES (66, 8, 25, 2);
INSERT INTO produse_comenzi VALUES (67, 13, 25, 1);
INSERT INTO produse_comenzi VALUES (68, 42, 25, 3);
INSERT INTO produse_comenzi VALUES (69, 47, 25, 1);

-- Comanda 26 (Client 13)
INSERT INTO produse_comenzi VALUES (70, 27, 26, 2);
INSERT INTO produse_comenzi VALUES (71, 32, 26, 1);

-- Comanda 27 (Client 14)
INSERT INTO produse_comenzi VALUES (72, 4, 27, 1);
INSERT INTO produse_comenzi VALUES (73, 9, 27, 3);
INSERT INTO produse_comenzi VALUES (74, 18, 27, 2);

-- Comanda 28 (Client 14)
INSERT INTO produse_comenzi VALUES (75, 33, 28, 1);
INSERT INTO produse_comenzi VALUES (76, 37, 28, 1);

-- Comanda 29 (Client 15)
INSERT INTO produse_comenzi VALUES (77, 5, 29, 1);
INSERT INTO produse_comenzi VALUES (78, 10, 29, 2);
INSERT INTO produse_comenzi VALUES (79, 19, 29, 2);
INSERT INTO produse_comenzi VALUES (80, 43, 29, 1);

-- Comanda 30 (Client 15)
INSERT INTO produse_comenzi VALUES (81, 28, 30, 3);
INSERT INTO produse_comenzi VALUES (82, 38, 30, 1);

-- Comanda 31 (Client 16)
INSERT INTO produse_comenzi VALUES (83, 14, 31, 1);
INSERT INTO produse_comenzi VALUES (84, 20, 31, 3);
INSERT INTO produse_comenzi VALUES (85, 44, 31, 2);

-- Comanda 32 (Client 16)
INSERT INTO produse_comenzi VALUES (86, 34, 32, 1);
INSERT INTO produse_comenzi VALUES (87, 39, 32, 1);

-- Comanda 33 (Client 17)
INSERT INTO produse_comenzi VALUES (88, 15, 33, 1);
INSERT INTO produse_comenzi VALUES (89, 23, 33, 2);
INSERT INTO produse_comenzi VALUES (90, 45, 33, 2);
INSERT INTO produse_comenzi VALUES (91, 50, 33, 1);

-- Comanda 34 (Client 17)
INSERT INTO produse_comenzi VALUES (92, 24, 34, 3);
INSERT INTO produse_comenzi VALUES (93, 29, 34, 2);

-- Comanda 35 (Client 18)
INSERT INTO produse_comenzi VALUES (94, 25, 35, 2);
INSERT INTO produse_comenzi VALUES (95, 30, 35, 1);
INSERT INTO produse_comenzi VALUES (96, 35, 35, 1);

-- Comanda 36 (Client 18)
INSERT INTO produse_comenzi VALUES (97, 40, 36, 1);
INSERT INTO produse_comenzi VALUES (98, 46, 36, 1);

-- Comanda 37 (Client 19)
INSERT INTO produse_comenzi VALUES (99, 1, 37, 1);
INSERT INTO produse_comenzi VALUES (100, 6, 37, 4);
INSERT INTO produse_comenzi VALUES (101, 11, 37, 1);

-- Comanda 38 (Client 19)
INSERT INTO produse_comenzi VALUES (102, 16, 38, 2);
INSERT INTO produse_comenzi VALUES (103, 21, 38, 1);

-- Comanda 39 (Client 20)
INSERT INTO produse_comenzi VALUES (104, 2, 39, 1);
INSERT INTO produse_comenzi VALUES (105, 7, 39, 3);
INSERT INTO produse_comenzi VALUES (106, 12, 39, 1);
INSERT INTO produse_comenzi VALUES (107, 41, 39, 2);

-- Comanda 40 (Client 20)
INSERT INTO produse_comenzi VALUES (108, 17, 40, 2);
INSERT INTO produse_comenzi VALUES (109, 22, 40, 1);

-- Comanda 41 (Client 21)
INSERT INTO produse_comenzi VALUES (110, 3, 41, 1);
INSERT INTO produse_comenzi VALUES (111, 8, 41, 2);
INSERT INTO produse_comenzi VALUES (112, 13, 41, 1);
INSERT INTO produse_comenzi VALUES (113, 42, 41, 3);

-- Comanda 42 (Client 21)
INSERT INTO produse_comenzi VALUES (114, 18, 42, 2);
INSERT INTO produse_comenzi VALUES (115, 23, 42, 1);

-- Comanda 43 (Client 22)
INSERT INTO produse_comenzi VALUES (116, 4, 43, 1);
INSERT INTO produse_comenzi VALUES (117, 9, 43, 3);
INSERT INTO produse_comenzi VALUES (118, 14, 43, 1);
INSERT INTO produse_comenzi VALUES (119, 43, 43, 2);

-- Comanda 44 (Client 22)
INSERT INTO produse_comenzi VALUES (120, 19, 44, 2);
INSERT INTO produse_comenzi VALUES (121, 24, 44, 1);

-- Comanda 45 (Client 23)
INSERT INTO produse_comenzi VALUES (122, 5, 45, 1);
INSERT INTO produse_comenzi VALUES (123, 10, 45, 2);
INSERT INTO produse_comenzi VALUES (124, 15, 45, 1);
INSERT INTO produse_comenzi VALUES (125, 44, 45, 2);

-- Comanda 46 (Client 23)
INSERT INTO produse_comenzi VALUES (126, 20, 46, 3);
INSERT INTO produse_comenzi VALUES (127, 25, 46, 1);

-- Comanda 47 (Client 24)
INSERT INTO produse_comenzi VALUES (128, 26, 47, 2);
INSERT INTO produse_comenzi VALUES (129, 31, 47, 1);
INSERT INTO produse_comenzi VALUES (130, 45, 47, 1);

-- Comanda 48 (Client 24)
INSERT INTO produse_comenzi VALUES (131, 27, 48, 3);
INSERT INTO produse_comenzi VALUES (132, 32, 48, 1);

-- Comanda 49 (Client 25)
INSERT INTO produse_comenzi VALUES (133, 28, 49, 2);
INSERT INTO produse_comenzi VALUES (134, 33, 49, 1);
INSERT INTO produse_comenzi VALUES (135, 46, 49, 1);

-- Comanda 50 (Client 25)
INSERT INTO produse_comenzi VALUES (136, 29, 50, 2);
INSERT INTO produse_comenzi VALUES (137, 34, 50, 1);

-- Comanda 51 (Client 26)
INSERT INTO produse_comenzi VALUES (138, 30, 51, 1);
INSERT INTO produse_comenzi VALUES (139, 35, 51, 1);
INSERT INTO produse_comenzi VALUES (140, 47, 51, 2);

-- Comanda 52 (Client 26)
INSERT INTO produse_comenzi VALUES (141, 36, 52, 1);
INSERT INTO produse_comenzi VALUES (142, 37, 52, 1);

-- Comanda 53 (Client 27)
INSERT INTO produse_comenzi VALUES (143, 38, 53, 1);
INSERT INTO produse_comenzi VALUES (144, 48, 53, 1);
INSERT INTO produse_comenzi VALUES (145, 49, 53, 1);

-- Comanda 54 (Client 27)
INSERT INTO produse_comenzi VALUES (146, 39, 54, 1);
INSERT INTO produse_comenzi VALUES (147, 50, 54, 1);

-- Comanda 55 (Client 28)
INSERT INTO produse_comenzi VALUES (148, 1, 55, 1);
INSERT INTO produse_comenzi VALUES (149, 6, 55, 3);
INSERT INTO produse_comenzi VALUES (150, 40, 55, 1);

-- Comanda 56 (Client 28)
INSERT INTO produse_comenzi VALUES (151, 2, 56, 1);
INSERT INTO produse_comenzi VALUES (152, 7, 56, 2);

-- Comanda 57 (Client 29)
INSERT INTO produse_comenzi VALUES (153, 3, 57, 1);
INSERT INTO produse_comenzi VALUES (154, 8, 57, 2);
INSERT INTO produse_comenzi VALUES (155, 11, 57, 1);
INSERT INTO produse_comenzi VALUES (156, 41, 57, 2);

-- Comanda 58 (Client 29)
INSERT INTO produse_comenzi VALUES (157, 9, 58, 3);
INSERT INTO produse_comenzi VALUES (158, 12, 58, 1);

-- Comanda 59 (Client 30)
INSERT INTO produse_comenzi VALUES (159, 4, 59, 1);
INSERT INTO produse_comenzi VALUES (160, 10, 59, 2);
INSERT INTO produse_comenzi VALUES (161, 42, 59, 1);

-- Comanda 60 (Client 30)
INSERT INTO produse_comenzi VALUES (162, 5, 60, 1);
INSERT INTO produse_comenzi VALUES (163, 13, 60, 1);

-- Comanda 61 (Client 31)
INSERT INTO produse_comenzi VALUES (164, 14, 61, 1);
INSERT INTO produse_comenzi VALUES (165, 15, 61, 1);
INSERT INTO produse_comenzi VALUES (166, 43, 61, 2);

-- Comanda 62 (Client 31)
INSERT INTO produse_comenzi VALUES (167, 16, 62, 2);
INSERT INTO produse_comenzi VALUES (168, 17, 62, 1);

-- Comanda 63 (Client 32)
INSERT INTO produse_comenzi VALUES (169, 18, 63, 3);
INSERT INTO produse_comenzi VALUES (170, 19, 63, 2);
INSERT INTO produse_comenzi VALUES (171, 44, 63, 1);

-- Comanda 64 (Client 32)
INSERT INTO produse_comenzi VALUES (172, 20, 64, 2);
INSERT INTO produse_comenzi VALUES (173, 21, 64, 1);

-- Comanda 65 (Client 33)
INSERT INTO produse_comenzi VALUES (174, 22, 65, 2);
INSERT INTO produse_comenzi VALUES (175, 23, 65, 1);
INSERT INTO produse_comenzi VALUES (176, 45, 65, 1);

-- Comanda 66 (Client 33)
INSERT INTO produse_comenzi VALUES (177, 24, 66, 3);
INSERT INTO produse_comenzi VALUES (178, 25, 66, 1);

-- Comanda 67 (Client 34)
INSERT INTO produse_comenzi VALUES (179, 26, 67, 2);
INSERT INTO produse_comenzi VALUES (180, 27, 67, 1);
INSERT INTO produse_comenzi VALUES (181, 46, 67, 1);

-- Comanda 68 (Client 34)
INSERT INTO produse_comenzi VALUES (182, 28, 68, 3);
INSERT INTO produse_comenzi VALUES (183, 29, 68, 1);

-- Comanda 69 (Client 35)
INSERT INTO produse_comenzi VALUES (184, 30, 69, 1);
INSERT INTO produse_comenzi VALUES (185, 31, 69, 1);
INSERT INTO produse_comenzi VALUES (186, 47, 69, 2);

-- Comanda 70 (Client 35)
INSERT INTO produse_comenzi VALUES (187, 32, 70, 1);
INSERT INTO produse_comenzi VALUES (188, 33, 70, 1);

-- Comanda 71 (Client 36)
INSERT INTO produse_comenzi VALUES (189, 34, 71, 1);
INSERT INTO produse_comenzi VALUES (190, 35, 71, 1);
INSERT INTO produse_comenzi VALUES (191, 48, 71, 1);

-- Comanda 72 (Client 36)
INSERT INTO produse_comenzi VALUES (192, 36, 72, 1);
INSERT INTO produse_comenzi VALUES (193, 37, 72, 1);

-- Comanda 73 (Client 37)
INSERT INTO produse_comenzi VALUES (194, 38, 73, 1);
INSERT INTO produse_comenzi VALUES (195, 39, 73, 1);
INSERT INTO produse_comenzi VALUES (196, 49, 73, 1);

-- Comanda 74 (Client 37)
INSERT INTO produse_comenzi VALUES (197, 40, 74, 1);
INSERT INTO produse_comenzi VALUES (198, 41, 74, 2);

-- Comanda 75 (Client 38)
INSERT INTO produse_comenzi VALUES (199, 42, 75, 1);
INSERT INTO produse_comenzi VALUES (200, 43, 75, 1);
INSERT INTO produse_comenzi VALUES (201, 50, 75, 1);

-- Comanda 76 (Client 38)
INSERT INTO produse_comenzi VALUES (202, 1, 76, 1);
INSERT INTO produse_comenzi VALUES (203, 2, 76, 1);

-- Comanda 77 (Client 39)
INSERT INTO produse_comenzi VALUES (204, 3, 77, 1);
INSERT INTO produse_comenzi VALUES (205, 4, 77, 1);
INSERT INTO produse_comenzi VALUES (206, 44, 77, 2);

-- Comanda 78 (Client 39)
INSERT INTO produse_comenzi VALUES (207, 5, 78, 1);
INSERT INTO produse_comenzi VALUES (208, 6, 78, 3);

-- Comanda 79 (Client 40)
INSERT INTO produse_comenzi VALUES (209, 7, 79, 2);
INSERT INTO produse_comenzi VALUES (210, 8, 79, 2);
INSERT INTO produse_comenzi VALUES (211, 45, 79, 1);

-- Comanda 80 (Client 40)
INSERT INTO produse_comenzi VALUES (212, 9, 80, 3);
INSERT INTO produse_comenzi VALUES (213, 10, 80, 2);

COMMIT;