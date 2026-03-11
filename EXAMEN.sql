--EXEMPLU PENTRU DISTRIBUIREA DATELOR IN NODURILE ROMANIA SI SPANIA

-- Insert in Romania (regiune_id=1)
INSERT INTO orase_global(oras_id, regiune_id, denumire, cod)
VALUES(1001, 1, 'Timisoara', 'TM');
COMMIT;

-- Insert in Spania (regiune_id=2)
INSERT INTO orase_global(oras_id, regiune_id, denumire, cod)
VALUES(1002, 2, 'Barcelona', 'BC');
COMMIT;

-- verificare ca cele doua orase sunt salvate in locul corect:
SELECT * FROM vlad.orase_ro    WHERE oras_id = 1001;
SELECT * FROM vali.orase_sp@bd_sp WHERE oras_id = 1002;

-- Stergerea datelor 
DELETE FROM orase_global WHERE oras_id = 1001;
DELETE FROM vali.orase_sp@bd_sp WHERE oras_id = 1002;
COMMIT;


-- EXEMPLU PENTRU VALIDAREA CONSTRANGERILOR INTR-O TABELA FRAGMENTATA

-- mai intai inseram un nou client (pentru care avem id generat de secventa) 
INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Test Cheie PK', TO_DATE('2000-12-03','YYYY-MM-DD'),
  'examen@exemplu.com', 'userExamen', 'parolaExamen', 'F'
);
commit;

-- clientul curent se va genera cu id-ul 1121

-- incercam sa fortam crearea unui client cu id-ul clientului creat anterior
INSERT INTO clienti_global (
  client_id, nume, data_nastere, email, username, parola, gen
) VALUES (
  1121, 'Test Cheie PK Duplicata', TO_DATE('2001-02-02','YYYY-MM-DD'),
  'examen2@exemplu.com', 'userExamen2', 'parolaExamen2', 'M'
);

-- Apoi pentru a testa unicitatea unui atribut, vom incerca sa cream un nou client cu aceesi adresa de e-mail

INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Test Unicitate Email', TO_DATE('1995-05-05','YYYY-MM-DD'),
  'examen2@exemplu.com', 'userExamen3', 'parolaExamen3', 'F'
);
commit;

-- si apoi testam daca se poate creea o adresa cu un utilizator care nu exista pentru constrangerea de cheie externa
-- cum nu am facut view global pentru adrese, vom face testul direct pe una din tabele

INSERT INTO adrese_ro (
  adresa_id, client_id, oras_id, strada, numarul
) VALUES (
  sec_adrese_ro.NEXTVAL, 9999, 1, 'Nu se poate', 1
);

 --vom sterge userul cu mail: examen@exemplu.com
delete from clienti_global where client_id = 1121;
commit;

-- EXEMPLU PENTRU VALIDAREA CONSTRANGERILOR INTR-O TABELA REPLICATA

INSERT INTO producatori_global(adresa_productie, nume)
VALUES ('Strada Curcubeului 12','Producator1');
COMMIT;

-- verificare cheie primara - generarea automata de secventa
INSERT INTO producatori_global(producator_id, adresa_productie, nume)
VALUES (51, 'Strada Poetilor 3','Producator2');
COMMIT;

--testam unicitatea numelui producatorului
INSERT INTO producatori_global(adresa_productie, nume)
VALUES ('Strada Randunicii 1', 'Producator2');
COMMIT;

-- testam si cheia straina
INSERT INTO vlad.producatori_produse_ro(producatori_produse_id, producator_id, produs_id)
VALUES (1000, 1000, 20);
COMMIT;

delete from producatori_global where producator_id = 51;
commit;