-- -- CREATE OR REPLACE TRIGGER t_orase_insert
-- -- INSTEAD OF INSERT ON orase_global -- presupunând că view-ul se cheamă așa
-- -- FOR EACH ROW
-- -- BEGIN
-- --   IF :new.regiune_id = 1 THEN -- 1 este pentru Romania
-- --     INSERT INTO vlad.orase_ro (oras_id, regiune_id, denumire, cod)
-- --     VALUES (:new.oras_id, :new.regiune_id, :new.denumire, :new.cod);
-- --   ELSIF :new.regiune_id = 2 THEN -- 2 este pentru Spania
-- --     INSERT INTO vali.orase_sp@bd_sp (oras_id, regiune_id, denumire, cod)
-- --     VALUES (:new.oras_id, :new.regiune_id, :new.denumire, :new.cod);
-- --   ELSE
-- --     RAISE_APPLICATION_ERROR(-20001, 'Regiune necunoscuta.');
-- --   END IF;
-- -- END;
-- -- /

CREATE OR REPLACE TRIGGER t_orase_dml
INSTEAD OF INSERT OR UPDATE OR DELETE ON orase_global
FOR EACH ROW
BEGIN
  -- INSERT operation
  IF INSERTING THEN
    IF :new.regiune_id = 1 THEN -- 1 este pentru Romania
      INSERT INTO vlad.orase_ro (oras_id, regiune_id, denumire, cod)
      VALUES (:new.oras_id, :new.regiune_id, :new.denumire, :new.cod);
    ELSIF :new.regiune_id = 2 THEN -- 2 este pentru Spania
      INSERT INTO vali.orase_sp@bd_sp (oras_id, regiune_id, denumire, cod)
      VALUES (:new.oras_id, :new.regiune_id, :new.denumire, :new.cod);
    ELSE
      RAISE_APPLICATION_ERROR(-20001, 'Regiune necunoscuta pentru inserare.');
    END IF;
  
  -- UPDATE operation
  ELSIF UPDATING THEN
    IF :old.regiune_id != :new.regiune_id THEN
      RAISE_APPLICATION_ERROR(-20002, 'Nu se poate schimba regiunea unui oras existent.');
    END IF;
    
    IF :new.regiune_id = 1 THEN -- Romania
      UPDATE vlad.orase_ro
      SET denumire = :new.denumire,
          cod = :new.cod
      WHERE oras_id = :old.oras_id;
    ELSIF :new.regiune_id = 2 THEN -- Spania
      UPDATE vali.orase_sp@bd_sp
      SET denumire = :new.denumire,
          cod = :new.cod
      WHERE oras_id = :old.oras_id;
    ELSE
      RAISE_APPLICATION_ERROR(-20003, 'Regiune necunoscuta pentru actualizare.');
    END IF;
  
  -- DELETE operation
  ELSIF DELETING THEN
    IF :old.regiune_id = 1 THEN -- Romania
      DELETE FROM vlad.orase_ro
      WHERE oras_id = :old.oras_id;
    ELSIF :old.regiune_id = 2 THEN -- Spania
      DELETE FROM vali.orase_sp@bd_sp
      WHERE oras_id = :old.oras_id;
    ELSE
      RAISE_APPLICATION_ERROR(-20004, 'Regiune necunoscuta pentru stergere.');
    END IF;
  END IF;
END;
/

-- Test de insert, update si delete pe orase_global
INSERT INTO orase_global (regiune_id, denumire, cod)
VALUES (1, 'Timisoara', 'TM');
commit;

UPDATE orase_global
SET denumire = 'Valcea',
    cod = 'VL'
WHERE oras_id = 10;
commit;

delete from orase_global where oras_id =10;
commit;


-- TREBUIA SA REFAC CU TOTUL DE LA ZERO !!!!!! userul are adresa, si nu adresa are user 
-- (trebuia sa am mnay to many in loc de one to many)

--eu aici folosesc secventa ca asa trebuia logic iar aplicatia incearca sa insereze 
-- userul doar in RO pentru ca nu trimite un id (daca e par sau impar) 
-- si crede ca trebuie sa lase secventa sa genereze 

--eu trebuie sa fac aplicatia sa stie regiunea in care vrea o persoana sa creeze entitatea
-- si sa o pasez sub forma 1 sau 2 care sa se fie calculata la inceput si in baza ei sa se insereze userul
create or replace TRIGGER t_clienti_dml
INSTEAD OF
  INSERT OR UPDATE OR DELETE
ON clienti_global
FOR EACH ROW
DECLARE
  v_exists_ro      NUMBER;
  v_exists_sp      NUMBER;
  v_new_client_id  NUMBER;
BEGIN
  -- INSERT: grab next RO sequence; if it's even, switch to SP
  IF INSERTING THEN
    v_new_client_id := vlad.sec_clienti_ro.NEXTVAL; --select max(cleint_id)+2  into v_new_client_id from vlad.clienti_ro
    IF MOD(v_new_client_id,2)=1 THEN
      -- odd → Romania
      INSERT INTO vlad.clienti_ro (
        client_id, nume, data_nastere, email, username, parola, gen
      ) VALUES (
        v_new_client_id,
        :new.nume,
        :new.data_nastere,
        :new.email,
        :new.username,
        :new.parola,
        :new.gen
      );
    ELSE
      -- even → Spania
      SELECT vali.sec_clienti_sp.NEXTVAL@BD_SP
        INTO v_new_client_id
        FROM dual;
      INSERT INTO vali.clienti_sp@BD_SP (
        client_id, nume, data_nastere, email, username, parola, gen
      ) VALUES (
        v_new_client_id,
        :new.nume,
        :new.data_nastere,
        :new.email,
        :new.username,
        :new.parola,
        :new.gen
      );
    END IF;

  -- UPDATE: disallow changing client_id, then update the proper fragment
  ELSIF UPDATING THEN
    IF :old.client_id != :new.client_id THEN
      RAISE_APPLICATION_ERROR(-20070,
        'Nu se poate schimba client_id.');
    END IF;

    SELECT COUNT(*) INTO v_exists_ro
      FROM vlad.clienti_ro
     WHERE client_id = :old.client_id;
    SELECT COUNT(*) INTO v_exists_sp
      FROM vali.clienti_sp@BD_SP
     WHERE client_id = :old.client_id;

    IF v_exists_ro = 1 THEN
      UPDATE vlad.clienti_ro
         SET nume          = :new.nume,
             data_nastere  = :new.data_nastere,
             email         = :new.email,
             username      = :new.username,
             parola        = :new.parola,
             gen           = :new.gen
       WHERE client_id    = :old.client_id;
    ELSIF v_exists_sp = 1 THEN
      UPDATE vali.clienti_sp@BD_SP
         SET nume          = :new.nume,
             data_nastere  = :new.data_nastere,
             email         = :new.email,
             username      = :new.username,
             parola        = :new.parola,
             gen           = :new.gen
       WHERE client_id    = :old.client_id;
    ELSE
      RAISE_APPLICATION_ERROR(-20071,
        'Client_id '||:old.client_id||' nu exista.');
    END IF;

  -- DELETE: find which fragment holds it, then delete
  ELSIF DELETING THEN
    SELECT COUNT(*) INTO v_exists_ro
      FROM vlad.clienti_ro
     WHERE client_id = :old.client_id;
    SELECT COUNT(*) INTO v_exists_sp
      FROM vali.clienti_sp@BD_SP
     WHERE client_id = :old.client_id;

    IF v_exists_ro = 1 THEN
      DELETE FROM vlad.clienti_ro
       WHERE client_id = :old.client_id;
    ELSIF v_exists_sp = 1 THEN
      DELETE FROM vali.clienti_sp@BD_SP
       WHERE client_id = :old.client_id;
    ELSE
      RAISE_APPLICATION_ERROR(-20072,
        'Client_id '||:old.client_id||' nu exista.');
    END IF;
  END IF;
END t_clienti_dml;
