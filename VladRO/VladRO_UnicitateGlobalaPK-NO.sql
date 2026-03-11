-- Triggers for România tables (verifică în Spania)
CREATE OR REPLACE TRIGGER trig_regiuni_ro
BEFORE INSERT OR UPDATE OF regiune_id ON regiuni_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM regiuni_sp@bd_sp
   WHERE regiune_id = :NEW.regiune_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul regiuni_sp conține deja această regiune_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_orase_ro
BEFORE INSERT OR UPDATE OF oras_id ON orase_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM orase_sp@bd_sp
   WHERE oras_id = :NEW.oras_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul orase_sp conține deja acest oras_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_adrese_ro
BEFORE INSERT OR UPDATE OF adresa_id ON adrese_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM adrese_sp@bd_sp
   WHERE adresa_id = :NEW.adresa_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul adrese_sp conține deja această adresa_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_clienti_ro
BEFORE INSERT OR UPDATE OF client_id ON clienti_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM clienti_sp@bd_sp
   WHERE client_id = :NEW.client_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul clienti_sp conține deja acest client_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_locatii_ro
BEFORE INSERT OR UPDATE OF locatie_id ON locatii_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM locatii_sp@bd_sp
   WHERE locatie_id = :NEW.locatie_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul locatii_sp conține deja această locatie_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_magazine_ro
BEFORE INSERT OR UPDATE OF magazin_id ON magazine_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM magazine_sp@bd_sp
   WHERE magazin_id = :NEW.magazin_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul magazine_sp conține deja acest magazin_id');
   END IF;
END;
/

-- CREATE OR REPLACE TRIGGER trig_producatori_ro
-- BEFORE INSERT OR UPDATE OF producator_id ON producatori_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM producatori_sp@bd_sp
--    WHERE producator_id = :NEW.producator_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_sp conține deja acest producator_id');
--    END IF;
-- END;
-- /

CREATE OR REPLACE TRIGGER trig_producatori_magazine_ro
BEFORE INSERT OR UPDATE OF producatori_magazine_id ON producatori_magazine_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM producatori_magazine_sp@bd_sp
   WHERE producatori_magazine_id = :NEW.producatori_magazine_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_magazine_sp conține deja acest producatori_magazine_id');
   END IF;
END;
/

-- CREATE OR REPLACE TRIGGER trig_produse_ro
-- BEFORE INSERT OR UPDATE OF produs_id ON produse_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM produse_sp@bd_sp
--    WHERE produs_id = :NEW.produs_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_sp conține deja acest produs_id');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_producatori_produse_ro
-- BEFORE INSERT OR UPDATE OF producatori_produse_id ON producatori_produse_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM producatori_produse_sp@bd_sp
--    WHERE producatori_produse_id = :NEW.producatori_produse_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_produse_sp conține deja acest producatori_produse_id');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_categorii_ro
-- BEFORE INSERT OR UPDATE OF categorie_id ON categorii_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM categorii_sp@bd_sp
--    WHERE categorie_id = :NEW.categorie_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul categorii_sp conține deja această categorie_id');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_produse_categorii_ro
-- BEFORE INSERT OR UPDATE OF produse_categorii_id ON produse_categorii_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM produse_categorii_sp@bd_sp
--    WHERE produse_categorii_id = :NEW.produse_categorii_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_categorii_sp conține deja acest produse_categorii_id');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_resurse_ro
-- BEFORE INSERT OR UPDATE OF resursa_id ON resurse_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM resurse_sp@bd_sp
--    WHERE resursa_id = :NEW.resursa_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul resurse_sp conține deja această resursa_id');
--    END IF;
-- END;
-- /

-- CREATE OR REPLACE TRIGGER trig_livrari_ro -- este replicat deci nu trebuia?
-- BEFORE INSERT OR UPDATE OF livrare_id ON livrari_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM livrari_sp@bd_sp
--    WHERE livrare_id = :NEW.livrare_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul livrari_sp conține deja această livrare_id');
--    END IF;
-- END;
-- /

-- drop trigger trig_livrari_ro;
-- commit;

CREATE OR REPLACE TRIGGER trig_comenzi_ro
BEFORE INSERT OR UPDATE OF comanda_id ON comenzi_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM comenzi_sp@bd_sp
   WHERE comanda_id = :NEW.comanda_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul comenzi_sp conține deja această comanda_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_plati_ro
BEFORE INSERT OR UPDATE OF plata_id ON plati_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM plati_sp@bd_sp
   WHERE plata_id = :NEW.plata_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul plati_sp conține deja această plata_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_facturi_ro
BEFORE INSERT OR UPDATE OF factura_id ON facturi_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM facturi_sp@bd_sp
   WHERE factura_id = :NEW.factura_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul facturi_sp conține deja această factura_id');
   END IF;
END;
/

-- CREATE OR REPLACE TRIGGER trig_oferte_ro -- este replicat deci nu trebuia?
-- BEFORE INSERT OR UPDATE OF oferta_id ON oferte_ro
-- FOR EACH ROW
-- DECLARE
--    nr NUMBER(4);
-- BEGIN
--    SELECT COUNT(*) INTO nr
--    FROM oferte_sp@bd_sp
--    WHERE oferta_id = :NEW.oferta_id;
--    IF (nr <> 0) THEN 
--       RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul oferte_sp conține deja această oferta_id');
--    END IF;
-- END;
-- /

-- drop trigger trig_oferte_ro;
-- commit;

CREATE OR REPLACE TRIGGER trig_produse_comenzi_ro
BEFORE INSERT OR UPDATE OF produse_comenzi_id ON produse_comenzi_ro
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM produse_comenzi_sp@bd_sp
   WHERE produse_comenzi_id = :NEW.produse_comenzi_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_comenzi_sp conține deja acest produse_comenzi_id');
   END IF;
END;
/

--test unicitate globala:
-- --sunt in vlad ro si pun o regiune noua cu id 3
-- INSERT INTO regiuni_ro (regiune_id, denumire, cod) VALUES (3, 'Italia', 'IT');
-- commit;
-- UPDATE regiuni_ro
--    SET regiune_id = 4
--  WHERE regiune_id = 3;
-- commit;
-- delete from regiuni_ro where regiune_id = 3;
-- commit;
-- --sunt in vali sp si incerc sa pun o regiune noua cu id 3
-- INSERT INTO regiuni_sp (regiune_id, denumire, cod) VALUES (4, 'Franta', 'FR');
-- commit;
-- delete from regiuni_sp where regiune_id = 4;
-- commit;