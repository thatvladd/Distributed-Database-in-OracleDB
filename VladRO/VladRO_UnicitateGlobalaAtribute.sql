-- Regiuni_ro triggers
CREATE OR REPLACE TRIGGER trig_uq_regiuni_denumire_ro
BEFORE INSERT OR UPDATE OF denumire ON regiuni_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.denumire = :NEW.denumire THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM regiuni_sp@bd_sp 
   WHERE denumire = :NEW.denumire;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20024, 'Denumire regiune deja există în fragmentul SP');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_regiuni_cod_ro
BEFORE INSERT OR UPDATE OF cod ON regiuni_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM regiuni_sp@bd_sp 
   WHERE cod = :NEW.cod;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20025, 'Cod regiune deja există în fragmentul SP');
   END IF;
END;
/

-- Orase_ro triggers
CREATE OR REPLACE TRIGGER trig_uq_orase_cod_ro
BEFORE INSERT OR UPDATE OF cod ON orase_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM orase_sp@bd_sp 
   WHERE cod = :NEW.cod;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20026, 'Cod oraș deja există în fragmentul SP');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_orase_regiune_ro
BEFORE INSERT OR UPDATE OF denumire, regiune_id ON orase_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.denumire = :NEW.denumire 
      AND :OLD.regiune_id = :NEW.regiune_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM orase_sp@bd_sp 
   WHERE denumire = :NEW.denumire AND regiune_id = :NEW.regiune_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20027, 'Oraș în această regiune deja există în fragmentul SP');
   END IF;
END;
/

-- Magazine_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_magazine_nume_ro
BEFORE INSERT OR UPDATE OF nume ON magazine_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM magazine_sp@bd_sp 
   WHERE nume = :NEW.nume;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20028, 'Nume magazin deja există în fragmentul SP');
   END IF;
END;
/

-- -- Producatori_ro triggers
-- CREATE OR REPLACE TRIGGER trig_uq_producatori_adresa_ro
-- BEFORE INSERT OR UPDATE OF adresa_productie ON producatori_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.adresa_productie = :NEW.adresa_productie THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_sp@bd_sp 
--    WHERE adresa_productie = :NEW.adresa_productie;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20029, 'Adresă producător deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_uq_producatori_nume_ro
-- BEFORE INSERT OR UPDATE OF nume ON producatori_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_sp@bd_sp 
--    WHERE nume = :NEW.nume;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20030, 'Nume producător deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- -- Categorii_ro triggers
-- CREATE OR REPLACE TRIGGER trig_uq_categorii_nume_ro
-- BEFORE INSERT OR UPDATE OF nume ON categorii_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.nume = :NEW.nume THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM categorii_sp@bd_sp 
--    WHERE nume = :NEW.nume;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20031, 'Nume categorie deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_uq_categorii_cod_ro
-- BEFORE INSERT OR UPDATE OF cod ON categorii_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.cod = :NEW.cod THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM categorii_sp@bd_sp 
--    WHERE cod = :NEW.cod;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20032, 'Cod categorie deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- Clienti_ro triggers
CREATE OR REPLACE TRIGGER trig_uq_clienti_email_ro
BEFORE INSERT OR UPDATE OF email ON clienti_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.email = :NEW.email THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM clienti_sp@bd_sp 
   WHERE email = :NEW.email;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20033, 'Email client deja există în fragmentul SP');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_uq_clienti_username_ro
BEFORE INSERT OR UPDATE OF username ON clienti_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.username = :NEW.username THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM clienti_sp@bd_sp 
   WHERE username = :NEW.username;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20034, 'Username client deja există în fragmentul SP');
   END IF;
END;
/

-- -- Oferte_ro trigger
-- CREATE OR REPLACE TRIGGER trig_uq_oferte_titlu_ro -- este replicat deci nu trebuia?
-- BEFORE INSERT OR UPDATE OF titlu ON oferte_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.titlu = :NEW.titlu THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM oferte_sp@bd_sp 
--    WHERE titlu = :NEW.titlu;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20035, 'Titlu ofertă deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- -- drop trigger trig_uq_oferte_titlu_ro;
-- -- commit;

-- -- -- Livrari_ro trigger
-- CREATE OR REPLACE TRIGGER trig_uq_livrari_metoda_ro -- este replicat deci nu trebuia?
-- BEFORE INSERT OR UPDATE OF metoda ON livrari_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.metoda = :NEW.metoda THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM livrari_sp@bd_sp 
--    WHERE metoda = :NEW.metoda;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20036, 'Metodă livrare deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- -- drop trigger trig_uq_livrari_metoda_ro;
-- -- commit;

-- -- Resurse_ro trigger
-- CREATE OR REPLACE TRIGGER trig_uq_resurse_produs_ro
-- BEFORE INSERT OR UPDATE OF produs_id ON resurse_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.produs_id = :NEW.produs_id THEN RETURN; END IF;
   
--    SELECT COUNT(*) INTO nr FROM resurse_sp@bd_sp 
--    WHERE produs_id = :NEW.produs_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20037, 'Produs ID deja există în resursele fragmentului SP');
--    END IF;
-- END;
-- /

-- Plati_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_plati_comanda_ro
BEFORE INSERT OR UPDATE OF comanda_id ON plati_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM plati_sp@bd_sp 
   WHERE comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20038, 'Comandă ID deja există în plățile fragmentului SP');
   END IF;
END;
/

-- Facturi_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_facturi_comanda_ro
BEFORE INSERT OR UPDATE OF comanda_id ON facturi_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; END IF;
   
   SELECT COUNT(*) INTO nr FROM facturi_sp@bd_sp 
   WHERE comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20039, 'Comandă ID deja există în facturile fragmentului SP');
   END IF;
END;
/

-- Produse_comenzi_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_produs_comanda_ro
BEFORE INSERT OR UPDATE OF produs_id, comanda_id ON produse_comenzi_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.produs_id = :NEW.produs_id 
      AND :OLD.comanda_id = :NEW.comanda_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM produse_comenzi_sp@bd_sp 
   WHERE produs_id = :NEW.produs_id AND comanda_id = :NEW.comanda_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20040, 'Combinație produs-comandă deja există în fragmentul SP');
   END IF;
END;
/

-- Adrese_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_adresa_client_ro
BEFORE INSERT OR UPDATE OF client_id, strada, numarul, apartamentul ON adrese_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.client_id = :NEW.client_id 
      AND :OLD.strada = :NEW.strada 
      AND NVL(:OLD.numarul, 0) = NVL(:NEW.numarul, 0)
      AND NVL(:OLD.apartamentul, 0) = NVL(:NEW.apartamentul, 0) THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM adrese_sp@bd_sp 
   WHERE client_id = :NEW.client_id 
   AND strada = :NEW.strada 
   AND NVL(numarul, 0) = NVL(:NEW.numarul, 0)
   AND NVL(apartamentul, 0) = NVL(:NEW.apartamentul, 0);
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20041, 'Adresă client deja există în fragmentul SP');
   END IF;
END;
/

-- Locatii_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_locatii_ro
BEFORE INSERT OR UPDATE OF strada, numar, oras_id ON locatii_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.strada = :NEW.strada 
      AND :OLD.numar = :NEW.numar 
      AND :OLD.oras_id = :NEW.oras_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM locatii_sp@bd_sp 
   WHERE strada = :NEW.strada 
   AND numar = :NEW.numar 
   AND oras_id = :NEW.oras_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20042, 'Locație deja există în fragmentul SP');
   END IF;
END;
/

-- Producatori_magazine_ro trigger
CREATE OR REPLACE TRIGGER trig_uq_pm_ro
BEFORE INSERT OR UPDATE OF producator_id, magazin_id ON producatori_magazine_ro
FOR EACH ROW
DECLARE
   nr NUMBER;
BEGIN
   IF UPDATING AND :OLD.producator_id = :NEW.producator_id 
      AND :OLD.magazin_id = :NEW.magazin_id THEN RETURN; 
   END IF;
   
   SELECT COUNT(*) INTO nr FROM producatori_magazine_sp@bd_sp 
   WHERE producator_id = :NEW.producator_id 
   AND magazin_id = :NEW.magazin_id;
   
   IF nr > 0 THEN
      RAISE_APPLICATION_ERROR(-20043, 'Asociere producător-magazin deja există în fragmentul SP');
   END IF;
END;
/

-- -- Produse_categorii_ro trigger
-- CREATE OR REPLACE TRIGGER trig_uq_pc_ro
-- BEFORE INSERT OR UPDATE OF produs_id, categorie_id ON produse_categorii_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.produs_id = :NEW.produs_id 
--       AND :OLD.categorie_id = :NEW.categorie_id THEN RETURN; 
--    END IF;
   
--    SELECT COUNT(*) INTO nr FROM produse_categorii_sp@bd_sp 
--    WHERE produs_id = :NEW.produs_id 
--    AND categorie_id = :NEW.categorie_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20044, 'Asociere produs-categorie deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- -- Producatori_produse_ro trigger
-- CREATE OR REPLACE TRIGGER trig_uq_pp_ro
-- BEFORE INSERT OR UPDATE OF producator_id, produs_id ON producatori_produse_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER;
-- BEGIN
--    IF UPDATING AND :OLD.producator_id = :NEW.producator_id 
--       AND :OLD.produs_id = :NEW.produs_id THEN RETURN; 
--    END IF;
   
--    SELECT COUNT(*) INTO nr FROM producatori_produse_sp@bd_sp 
--    WHERE producator_id = :NEW.producator_id 
--    AND produs_id = :NEW.produs_id;
   
--    IF nr > 0 THEN
--       RAISE_APPLICATION_ERROR(-20045, 'Asociere producător-produs deja există în fragmentul SP');
--    END IF;
-- END;
-- /

-- -- test unicitate atribut
-- -- --- 2a. Test INSERT valid (Italia, id nou)
-- INSERT INTO regiuni_ro (regiune_id, denumire, cod)
-- VALUES (99, 'Italia', 'IT');
-- COMMIT;  -- AR TRECE

-- -- --- 2b. Test INSERT eroare: cod = 'SP' există în regiuni_sp@bd_sp
-- INSERT INTO regiuni_ro (regiune_id, denumire, cod)
-- VALUES (100, 'Test-Spain', 'SP');
-- --   => ORA-20025: Cod regiune deja există în fragmentul SP
-- ROLLBACK;

-- -- --- 2c. Test UPDATE eroare: schimbăm cod-ul 99 în 'SP'
-- UPDATE regiuni_ro
--    SET cod = 'SP'
--  WHERE regiune_id = 99;
-- --   => ORA-20025
-- ROLLBACK;

-- -- --- Cleanup regiuni_ro
-- DELETE FROM regiuni_ro WHERE regiune_id = 99;
-- COMMIT;