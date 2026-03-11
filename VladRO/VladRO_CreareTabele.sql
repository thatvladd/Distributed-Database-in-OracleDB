--test functionare: conectare la RO cu BD_ro
--select * from tab@BD_SP;

--creare tabela regiuni_ro ---------------------------------------------------------------------------
CREATE TABLE regiuni_ro AS
      SELECT * FROM vladd_all.regiuni
      WHERE denumire='Romania';

--creare tabela orase_ro ---------------------------------------------------------------------------

create table orase_ro as
select a.*
from vladd_all.orase a
where exists (select 1 from regiuni_ro b where a.regiune_id = b.regiune_id);

--creare tabela adrese_ro ---------------------------------------------------------------------------

create table adrese_ro as
select a.*
from vladd_all.adrese a
where exists (select 1 from orase_ro b where a.oras_id = b.oras_id);

--creare tabela clienti_ro ---------------------------------------------------------------------------

create table clienti_ro as
select a.*
from vladd_all.clienti a
where exists (select 1 from adrese_ro b where a.client_id = b.client_id);

--creare tabela locatii_ro ---------------------------------------------------------------------------

create table locatii_ro as
select a.*
from vladd_all.locatii a
where exists (select 1 from orase_ro b where a.oras_id = b.oras_id);

--creare tabela magazine_ro ---------------------------------------------------------------------------

create table magazine_ro as
select a.*
from vladd_all.magazine a
where exists (select 1 from locatii_ro b where a.locatie_id = b.locatie_id);

--creare tabela producatori_ro ---------------------------------------------------------------------------

-- create table producatori_ro as
-- select a.*
-- from vladd_all.producatori a
-- where exists (
--   select 1 
--   from vladd_all.producatori_magazine pm
--   join magazine_ro m on pm.magazin_id = m.magazin_id 
--   where pm.producator_id = a.producator_id
-- );

create table producatori_ro as
select *
from vladd_all.producatori;

--creare tabela producatori_magazine_ro ---------------------------------------------------------------------------

CREATE TABLE producatori_magazine_ro AS
SELECT pm.*
FROM vladd_all.producatori_magazine pm
WHERE EXISTS (
  SELECT 1 FROM producatori_ro p WHERE pm.producator_id = p.producator_id
)
AND EXISTS (
  SELECT 1 FROM magazine_ro m WHERE pm.magazin_id = m.magazin_id
);

--creare tabela comenzi_ro ---------------------------------------------------------------------------

create table comenzi_ro as
select a.*
from vladd_all.comenzi a
where exists (select 1 from clienti_ro b where a.client_id = b.client_id);

--creare tabela plati_ro ---------------------------------------------------------------------------

create table plati_ro as
select a.*
from vladd_all.plati a
where exists (select 1 from comenzi_ro b where a.comanda_id = b.comanda_id);

--creare tabela facturi_ro ---------------------------------------------------------------------------

create table facturi_ro as
select a.*
from vladd_all.facturi a
where exists (select 1 from comenzi_ro b where a.comanda_id = b.comanda_id);

--creare tabela produse_ro ---------------------------------------------------------------------------

-- CREATE TABLE produse_ro AS
-- SELECT a.*
-- FROM vladd_all.produse a
-- WHERE EXISTS (
--   SELECT 1
--   FROM vladd_all.producatori_produse pp
--   JOIN producatori_ro p ON pp.producator_id = p.producator_id
--   WHERE pp.produs_id = a.produs_id
-- );

create table produse_ro as
select * 
from vladd_all.produse;

--creare tabela producatori_produse_ro ---------------------------------------------------------------------------

-- CREATE TABLE producatori_produse_ro AS
-- SELECT pm.*
-- FROM vladd_all.producatori_produse pm
-- WHERE EXISTS (
--   SELECT 1 FROM producatori_ro p WHERE pm.producator_id = p.producator_id
-- )
-- AND EXISTS (
--   SELECT 1 FROM produse_ro m WHERE pm.produs_id = m.produs_id
-- );

create table producatori_produse_ro AS
select * 
from vladd_all.producatori_produse;

--creare tabela categorii_ro ---------------------------------------------------------------------------

-- create table categorii_ro as
-- select a.*
-- from vladd_all.categorii a
-- where exists (select 1 
--    from vladd_all.produse_categorii pc 
--    join produse_ro p on pc.produs_id = p.produs_id
--    where pc.categorie_id = a.categorie_id);

create table categorii_ro as
select *
from vladd_all.categorii;

--creare tabela produse_categorii_ro ---------------------------------------------------------------------------

-- CREATE TABLE produse_categorii_ro AS
-- SELECT pm.*
-- FROM vladd_all.produse_categorii pm
-- WHERE EXISTS (
--   SELECT 1 FROM categorii_ro p WHERE pm.categorie_id = p.categorie_id
-- )
-- AND EXISTS (
--   SELECT 1 FROM produse_ro m WHERE pm.produs_id = m.produs_id
-- );

create table produse_categorii_ro as
select *
from vladd_all.produse_categorii;

--creare tabela resurse_ro ---------------------------------------------------------------------------

-- create table resurse_ro as
-- select a.*
-- from vladd_all.resurse a
-- where exists (select 1 from produse_ro b where a.produs_id = b.produs_id);

create table resurse_ro as
select *
from vladd_all.resurse;


--creare tabela livrari_ro ---------------------------------------------------------------------------

create table livrari_ro as
select * 
from vladd_all.livrari;


--creare tabela oferte_ro ---------------------------------------------------------------------------

create table oferte_ro as
select *
from vladd_all.oferte;


--creare tabela plati_ro ---------------------------------------------------------------------------

CREATE TABLE produse_comenzi_ro AS
SELECT pc.*
FROM vladd_all.produse_comenzi pc
WHERE EXISTS (
  SELECT 1 FROM produse_ro p WHERE pc.produs_id = p.produs_id
)
AND EXISTS (
  SELECT 1 FROM comenzi_ro c WHERE pc.comanda_id = c.comanda_id
);

