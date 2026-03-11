-- Triggers for Spania tables (verifică în România)
CREATE OR REPLACE TRIGGER trig_regiuni_sp
BEFORE INSERT OR UPDATE OF regiune_id ON regiuni_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM regiuni_ro@bd_ro
   WHERE regiune_id = :NEW.regiune_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul regiuni_ro conține deja această regiune_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_orase_sp
BEFORE INSERT OR UPDATE OF oras_id ON orase_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM orase_ro@bd_ro
   WHERE oras_id = :NEW.oras_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul orase_ro conține deja acest oras_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_adrese_sp
BEFORE INSERT OR UPDATE OF adresa_id ON adrese_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM adrese_ro@bd_ro
   WHERE adresa_id = :NEW.adresa_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul adrese_ro conține deja această adresa_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_clienti_sp
BEFORE INSERT OR UPDATE OF client_id ON clienti_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM clienti_ro@bd_ro
   WHERE client_id = :NEW.client_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul clienti_ro conține deja acest client_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_locatii_sp
BEFORE INSERT OR UPDATE OF locatie_id ON locatii_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM locatii_ro@bd_ro
   WHERE locatie_id = :NEW.locatie_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul locatii_ro conține deja această locatie_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_magazine_sp
BEFORE INSERT OR UPDATE OF magazin_id ON magazine_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM magazine_ro@bd_ro
   WHERE magazin_id = :NEW.magazin_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul magazine_ro conține deja acest magazin_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_producatori_sp
BEFORE INSERT OR UPDATE OF producator_id ON producatori_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM producatori_ro@bd_ro
   WHERE producator_id = :NEW.producator_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_ro conține deja acest producator_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_producatori_magazine_sp
BEFORE INSERT OR UPDATE OF producatori_magazine_id ON producatori_magazine_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM producatori_magazine_ro@bd_ro
   WHERE producatori_magazine_id = :NEW.producatori_magazine_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_magazine_ro conține deja acest producatori_magazine_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_produse_sp
BEFORE INSERT OR UPDATE OF produs_id ON produse_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM produse_ro@bd_ro
   WHERE produs_id = :NEW.produs_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_ro conține deja acest produs_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_producatori_produse_sp
BEFORE INSERT OR UPDATE OF producatori_produse_id ON producatori_produse_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM producatori_produse_ro@bd_ro
   WHERE producatori_produse_id = :NEW.producatori_produse_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul producatori_produse_ro conține deja acest producatori_produse_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_categorii_sp
BEFORE INSERT OR UPDATE OF categorie_id ON categorii_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM categorii_ro@bd_ro
   WHERE categorie_id = :NEW.categorie_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul categorii_ro conține deja această categorie_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_produse_categorii_sp
BEFORE INSERT OR UPDATE OF produse_categorii_id ON produse_categorii_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM produse_categorii_ro@bd_ro
   WHERE produse_categorii_id = :NEW.produse_categorii_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_categorii_ro conține deja acest produse_categorii_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_resurse_sp
BEFORE INSERT OR UPDATE OF resursa_id ON resurse_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM resurse_ro@bd_ro
   WHERE resursa_id = :NEW.resursa_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul resurse_ro conține deja această resursa_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_livrari_sp -- este replicat deci nu trebuia?
BEFORE INSERT OR UPDATE OF livrare_id ON livrari_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM livrari_ro@bd_ro
   WHERE livrare_id = :NEW.livrare_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul livrari_ro conține deja această livrare_id');
   END IF;
END;
/

-- drop trigger trig_livrari_sp;
-- commit;

CREATE OR REPLACE TRIGGER trig_comenzi_sp
BEFORE INSERT OR UPDATE OF comanda_id ON comenzi_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM comenzi_ro@bd_ro
   WHERE comanda_id = :NEW.comanda_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul comenzi_ro conține deja această comanda_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_plati_sp
BEFORE INSERT OR UPDATE OF plata_id ON plati_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM plati_ro@bd_ro
   WHERE plata_id = :NEW.plata_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul plati_ro conține deja această plata_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_facturi_sp
BEFORE INSERT OR UPDATE OF factura_id ON facturi_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM facturi_ro@bd_ro
   WHERE factura_id = :NEW.factura_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul facturi_ro conține deja această factura_id');
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trig_oferte_sp -- este replicat deci nu trebuia?
BEFORE INSERT OR UPDATE OF oferta_id ON oferte_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM oferte_ro@bd_ro
   WHERE oferta_id = :NEW.oferta_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul oferte_ro conține deja această oferta_id');
   END IF;
END;
/

-- drop trigger trig_oferte_sp;
-- commit;

CREATE OR REPLACE TRIGGER trig_produse_comenzi_sp
BEFORE INSERT OR UPDATE OF produse_comenzi_id ON produse_comenzi_sp
FOR EACH ROW
DECLARE
   nr NUMBER(4);
BEGIN
   SELECT COUNT(*) INTO nr
   FROM produse_comenzi_ro@bd_ro
   WHERE produse_comenzi_id = :NEW.produse_comenzi_id;
   IF (nr <> 0) THEN 
      RAISE_APPLICATION_ERROR(-20001, 'Constrângere cheie primară încălcată. Fragmentul produse_comenzi_ro conține deja acest produse_comenzi_id');
   END IF;
END;
/

-- --test unicitate globala:
-- --sunt in vali sp si pun o regiune noua cu id 3
-- INSERT INTO regiuni_sp (regiune_id, denumire, cod) VALUES (3, 'Italia', 'IT');
-- commit;
-- UPDATE regiuni_sp
--    SET regiune_id = 4
--  WHERE regiune_id = 3;
-- commit;
-- delete from regiuni_sp where regiune_id = 3;
-- commit;
-- --sunt in vlad ro si incerc sa pun o regiune noua cu id 3
-- INSERT INTO regiuni_ro (regiune_id, denumire, cod) VALUES (4, 'Franta', 'FR');
-- commit;
-- delete from regiuni_ro where regiune_id = 4;
-- commit;

