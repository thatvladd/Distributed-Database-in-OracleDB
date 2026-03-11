-- Regiuni_sp triggers
CREATE OR REPLACE TRIGGER trig_uq_regiuni_denumire_sp
BEFORE INSERT OR UPDATE OF denumire ON regiuni_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.denumire = :NEW.denumire THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM regiuni_ro@bd_ro 
   WHERE denumire = :NEW.denumire;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20002, 'Denumire regiune deja există în fragmentul RO');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_regiuni_cod_sp
BEFORE INSERT OR UPDATE OF cod ON regiuni_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM regiuni_ro@bd_ro 
   WHERE cod = :NEW.cod;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20003, 'Cod regiune deja există în fragmentul RO');
   END IF;
END;
/

-- Orase_sp triggers
CREATE OR REPLACE TRIGGER trig_uq_orase_cod_sp
BEFORE INSERT OR UPDATE OF cod ON orase_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM orase_ro@bd_ro 
   WHERE cod = :NEW.cod;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20004, 'Cod oraș deja există în fragmentul RO');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_orase_regiune_sp
BEFORE INSERT OR UPDATE OF denumire, regiune_id ON orase_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.denumire = :NEW.denumire 
      AND :OLD.regiune_id = :NEW.regiune_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM orase_ro@bd_ro 
   WHERE denumire = :NEW.denumire AND regiune_id = :NEW.regiune_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20005, 'Oraș în această regiune deja există în fragmentul RO');
   END IF;
END;
/

-- Magazine_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_magazine_nume_sp
BEFORE INSERT OR UPDATE OF nume ON magazine_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM magazine_ro@bd_ro 
   WHERE nume = :NEW.nume;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20006, 'Nume magazin deja există în fragmentul RO');
   END IF;
END;
/

-- -- Producatori_sp triggers
-- CREATE OR REPLACE TRIGGER trig_uq_producatori_adresa_sp
-- BEFORE INSERT OR UPDATE OF adresa_productie ON producatori_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.adresa_productie = :NEW.adresa_productie THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_ro@bd_ro 
--    WHERE adresa_productie = :NEW.adresa_productie;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20007, 'Adresă producător deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_uq_producatori_nume_sp
-- BEFORE INSERT OR UPDATE OF nume ON producatori_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_ro@bd_ro 
--    WHERE nume = :NEW.nume;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20008, 'Nume producător deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- -- Categorii_sp triggers
-- CREATE OR REPLACE TRIGGER trig_uq_categorii_nume_sp
-- BEFORE INSERT OR UPDATE OF nume ON categorii_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM categorii_ro@bd_ro 
--    WHERE nume = :NEW.nume;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20009, 'Nume categorie deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_uq_categorii_cod_sp
-- BEFORE INSERT OR UPDATE OF cod ON categorii_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM categorii_ro@bd_ro 
--    WHERE cod = :NEW.cod;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20010, 'Cod categorie deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- Clienti_sp triggers
CREATE OR REPLACE TRIGGER trig_uq_clienti_email_sp
BEFORE INSERT OR UPDATE OF email ON clienti_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.email = :NEW.email THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM clienti_ro@bd_ro 
   WHERE email = :NEW.email;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20011, 'Email client deja există în fragmentul RO');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_clienti_username_sp
BEFORE INSERT OR UPDATE OF username ON clienti_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.username = :NEW.username THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM clienti_ro@bd_ro 
   WHERE username = :NEW.username;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20012, 'Username client deja există în fragmentul RO');
   END IF;
END;
/

-- -- Oferte_sp trigger
-- CREATE OR REPLACE TRIGGER trig_uq_oferte_titlu_sp -- este replicat deci nu trebuia
-- BEFORE INSERT OR UPDATE OF titlu ON oferte_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.titlu = :NEW.titlu THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM oferte_ro@bd_ro 
--    WHERE titlu = :NEW.titlu;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20013, 'Titlu ofertă deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- -- drop trigger trig_uq_oferte_titlu_sp;
-- -- commit;

-- -- Livrari_sp trigger
-- CREATE OR REPLACE TRIGGER trig_uq_livrari_metoda_sp -- este replicat deci nu trebuie
-- BEFORE INSERT OR UPDATE OF metoda ON livrari_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.metoda = :NEW.metoda THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM livrari_ro@bd_ro 
--    WHERE metoda = :NEW.metoda;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20014, 'Metodă livrare deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- -- drop trigger trig_uq_livrari_metoda_sp;
-- -- commit;

-- -- Resurse_sp trigger
-- CREATE OR REPLACE TRIGGER trig_uq_resurse_produs_sp
-- BEFORE INSERT OR UPDATE OF produs_id ON resurse_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.produs_id = :NEW.produs_id THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM resurse_ro@bd_ro 
--    WHERE produs_id = :NEW.produs_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20015, 'Produs ID deja există în resursele fragmentului RO');
--    END IF;
-- END;
-- /

-- Plati_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_plati_comanda_sp
BEFORE INSERT OR UPDATE OF comanda_id ON plati_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM plati_ro@bd_ro 
   WHERE comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20016, 'Comandă ID deja există în plățile fragmentului RO');
   END IF;
END;
/

-- Facturi_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_facturi_comanda_sp
BEFORE INSERT OR UPDATE OF comanda_id ON facturi_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM facturi_ro@bd_ro 
   WHERE comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20017, 'Comandă ID deja există în facturile fragmentului RO');
   END IF;
END;
/

-- Produse_comenzi_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_produs_comanda_sp
BEFORE INSERT OR UPDATE OF produs_id, comanda_id ON produse_comenzi_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.produs_id = :NEW.produs_id 
      AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM produse_comenzi_ro@bd_ro 
   WHERE produs_id = :NEW.produs_id AND comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20018, 'Combinație produs-comandă deja există în fragmentul RO');
   END IF;
END;
/

-- Adrese_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_adresa_client_sp
BEFORE INSERT OR UPDATE OF client_id, strada, numarul, apartamentul ON adrese_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.client_id = :NEW.client_id 
      AND :OLD.strada = :NEW.strada 
      AND NVL(:OLD.numarul, 0) = NVL(:NEW.numarul, 0)
      AND NVL(:OLD.apartamentul, 0) = NVL(:NEW.apartamentul, 0) THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM adrese_ro@bd_ro 
   WHERE client_id = :NEW.client_id 
   AND strada = :NEW.strada 
   AND NVL(numarul, 0) = NVL(:NEW.numarul, 0)
   AND NVL(apartamentul, 0) = NVL(:NEW.apartamentul, 0);
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20019, 'Adresă client deja există în fragmentul RO');
   END IF;
END;
/

-- Locatii_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_locatii_sp
BEFORE INSERT OR UPDATE OF strada, numar, oras_id ON locatii_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.strada = :NEW.strada 
      AND :OLD.numar = :NEW.numar 
      AND :OLD.oras_id = :NEW.oras_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM locatii_ro@bd_ro 
   WHERE strada = :NEW.strada 
   AND numar = :NEW.numar 
   AND oras_id = :NEW.oras_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20020, 'Locație deja există în fragmentul RO');
   END IF;
END;
/

-- Producatori_magazine_sp trigger
CREATE OR REPLACE TRIGGER trig_uq_pm_sp
BEFORE INSERT OR UPDATE OF producator_id, magazin_id ON producatori_magazine_sp
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.producator_id = :NEW.producator_id 
      AND :OLD.magazin_id = :NEW.magazin_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM producatori_magazine_ro@bd_ro 
   WHERE producator_id = :NEW.producator_id 
   AND magazin_id = :NEW.magazin_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20021, 'Asociere producător-magazin deja există în fragmentul RO');
   END IF;
END;
/

-- -- Produse_categorii_sp trigger
-- CREATE OR REPLACE TRIGGER trig_uq_pc_sp
-- BEFORE INSERT OR UPDATE OF produs_id, categorie_id ON produse_categorii_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.produs_id = :NEW.produs_id 
--       AND :OLD.categorie_id = :NEW.categorie_id THEN RETURN; 
--    END IF;
   
--    SELECT COUNT(*) INTO nr FROM produse_categorii_ro@bd_ro 
--    WHERE produs_id = :NEW.produs_id 
--    AND categorie_id = :NEW.categorie_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20022, 'Asociere produs-categorie deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- -- Producatori_produse_sp trigger
-- CREATE OR REPLACE TRIGGER trig_uq_pp_sp
-- BEFORE INSERT OR UPDATE OF producator_id, produs_id ON producatori_produse_sp
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.producator_id = :NEW.producator_id 
--       AND :OLD.produs_id = :NEW.produs_id THEN RETURN; 
--    END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_produse_ro@bd_ro 
--    WHERE producator_id = :NEW.producator_id 
--    AND produs_id = :NEW.produs_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20023, 'Asociere producător-produs deja există în fragmentul RO');
--    END IF;
-- END;
-- /

-- -- test unicitate atribut
-- -- --- 1a. Test INSERT valid (Italia, id nou)
-- INSERT INTO regiuni_sp (regiune_id, denumire, cod)
-- VALUES (3, 'Italia', 'IT');
-- COMMIT;  -- AR TRECE

-- -- --- 1b. Test INSERT eroare: id = 1 există deja în regiuni_ro@bd_ro
-- INSERT INTO regiuni_sp (regiune_id, denumire, cod)
-- VALUES (3, 'Italia-Fake', 'IT');
-- --   => ORA-20001: Constrângere cheie primară încălcată. Fragmentul regiuni_ro conține deja această regiune_id
-- ROLLBACK;

-- -- --- 1c. Test UPDATE eroare: schimbăm id-ul 3 în 1
-- -- (presupunem că avem rândul 3 din pasul 1a)
-- UPDATE regiuni_sp
--    SET regiune_id = 1
--  WHERE regiune_id = 3;
-- --   => ORA-20001 (same mesaj)
-- ROLLBACK;

-- -- --- Cleanup regiuni_sp
-- DELETE FROM regiuni_sp WHERE regiune_id = 3;
-- COMMIT;