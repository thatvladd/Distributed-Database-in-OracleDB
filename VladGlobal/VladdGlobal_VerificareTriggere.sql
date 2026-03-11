--trigger trig_clienti_global - trigger pe tabela fragmentata teste:



--test de cheie primara
-- a) inseram 
INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Test PK', TO_DATE('2000-01-01','YYYY-MM-DD'),
  'pk1@example.com', 'pkuser1', 'pwd', 'M'
);
commit;

--test de cheie primara
-- a) inseram 
INSERT INTO clienti_global (
 nume, data_nastere, email, username, parola, gen
) VALUES (
 'EXAM TEST', TO_DATE('2000-01-01','YYYY-MM-DD'),
 'exam.test@example.com', 'examuser', 'pass', 'F'
);
commit;

-- b) forced duplicate PK (pick the generated ID from step a; say it was 1001)
INSERT INTO clienti_global (
  client_id, nume, data_nastere, email, username, parola, gen
) VALUES (
  1001, 'Dup PK', TO_DATE('2001-02-02','YYYY-MM-DD'),
  'pk2@example.com', 'pkuser2', 'pwd', 'F'
);
--constrangerea aceasta nu poate fi violata pentru
-- ca in trigger se foloseste secventa care nu lasa id-urile sa se repete!

INSERT INTO clienti_global (
  client_id, nume, data_nastere, email, username, parola, gen
) VALUES (
  1001, 'EXAM TEST 2', TO_DATE('2001-02-02','YYYY-MM-DD'),
  'exam.test2@example.com', 'examuser2', 'pass2', 'F'
);
commit;

-- a) insert with new email ⇒ succeeds
INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Test UQ', TO_DATE('1995-05-05','YYYY-MM-DD'),
  'unique@example.com', 'uquser', 'pwd', 'F'
);
commit;

-- b) insert another with same email ⇒ fails
INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Dup Email', TO_DATE('1996-06-06','YYYY-MM-DD'),
  'unique@example.com', 'uquser2', 'pwd', 'M'
);
-- ORA-00001: unique constraint (VLADD_ALL.UQ_CLIENTI_EMAIL_RO) violated

INSERT INTO clienti_global (
  nume, data_nastere, email, username, parola, gen
) VALUES (
  'Duplicate', TO_DATE('1996-06-06','YYYY-MM-DD'),
  'exam.test2@example.com', 'uquser22', 'pdswd', 'M'
);

-- Assuming you have a clienti_global trigger and an adrese_global view,
-- but directly on the RO fragment:

-- Attempt to insert an address for a non‐existent client_id ⇒ fails
INSERT INTO adrese_ro (
  adresa_id, client_id, oras_id, strada, numarul
) VALUES (
  sec_adrese_ro.NEXTVAL, 9999, 1, 'NoSuch', 1
);
-- ORA-02291: integrity constraint (VLADD_ALL.FK_ADRESE_CLIENTI_RO) violated - parent key not found


delete from clienti_global where client_id = 1041; --vom sterge userul cu mail: exam.test@gmail.com
commit;



---------------------------------------------------------------------------------------------------------------------------------------

-- primul insert 

INSERT INTO producatori_global(adresa_productie, nume)
VALUES('Strada Florilor 5, RO','TestProdus1');
COMMIT;


-- verificare cheie primara
INSERT INTO producatori_global(producator_id, adresa_productie, nume)
VALUES(31, 'Strada Florilor 5, RO','TestProdus1');
COMMIT;


delete from producatori_global where producator_id = 31;
commit;