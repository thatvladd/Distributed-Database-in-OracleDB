--creare tabele SP - conectat la SP

--creare tabela regiuni_sp ---------------------------------------------------------------------------

create table regiuni_sp as
select * 
from vladd_all.regiuni@BD_RO
where denumire='Spania';

--creare tabela orase_sp ---------------------------------------------------------------------------

create table orase_sp as
select a.*
from vladd_all.orase@bd_ro a
where exists (select 1 from regiuni_sp b where a.regiune_id = b.regiune_id);

--creare tabela adrese_sp ---------------------------------------------------------------------------

create table adrese_sp as
select a.*
from vladd_all.adrese@bd_ro a
where exists (select 1 from orase_sp b where a.oras_id = b.oras_id);

--creare tabela clienti_sp ---------------------------------------------------------------------------

create table clienti_sp as
select a.*
from vladd_all.clienti@bd_ro a
where exists (select 1 from adrese_sp b where a.client_id = b.client_id);

--creare tabela locatii_sp ---------------------------------------------------------------------------

create table locatii_sp as
select a.*
from vladd_all.locatii@bd_ro a
where exists (select 1 from orase_sp b where a.oras_id = b.oras_id);

--creare tabela magazine_sp ---------------------------------------------------------------------------

create table magazine_sp as
select a.*
from vladd_all.magazine@bd_ro a
where exists (select 1 from locatii_sp b where a.locatie_id = b.locatie_id);

--creare tabela producatori_sp ---------------------------------------------------------------------------

-- create table producatori_sp as
-- select a.*
-- from vladd_all.producatori@bd_ro a
-- where exists (
--   select 1 
--   from vladd_all.producatori_magazine@bd_ro pm
--   join magazine_sp m on pm.magazin_id = m.magazin_id 
--   where pm.producator_id = a.producator_id
-- );

create table producatori_sp as
select *
from vladd_all.producatori@BD_RO;

--creare tabela producatori_magazine_sp ---------------------------------------------------------------------------

CREATE TABLE producatori_magazine_sp AS
SELECT pm.*
FROM vladd_all.producatori_magazine@bd_ro pm
WHERE EXISTS (
  SELECT 1 FROM producatori_sp p WHERE pm.producator_id = p.producator_id
)
AND EXISTS (
  SELECT 1 FROM magazine_sp m WHERE pm.magazin_id = m.magazin_id
);

--creare tabela comenzi_sp ---------------------------------------------------------------------------

create table comenzi_sp as
select a.*
from vladd_all.comenzi@bd_ro a
where exists (select 1 from clienti_sp b where a.client_id = b.client_id);

--creare tabela plati_sp ---------------------------------------------------------------------------

create table plati_sp as
select a.*
from vladd_all.plati@bd_ro a
where exists (select 1 from comenzi_sp b where a.comanda_id = b.comanda_id);

--creare tabela facturi_sp ---------------------------------------------------------------------------

create table facturi_sp as
select a.*
from vladd_all.facturi@bd_ro a
where exists (select 1 from comenzi_sp b where a.comanda_id = b.comanda_id);

--creare tabela produse_sp ---------------------------------------------------------------------------

-- CREATE TABLE produse_sp AS
-- SELECT a.*
-- FROM vladd_all.produse@bd_ro a
-- WHERE EXISTS (
--   SELECT 1
--   FROM vladd_all.producatori_produse@bd_ro pp
--   JOIN producatori_sp p ON pp.producator_id = p.producator_id
--   WHERE pp.produs_id = a.produs_id
-- );

create table produse_sp as
select * 
from vladd_all.produse@BD_RO;

--creare tabela producatori_produse_sp ---------------------------------------------------------------------------

-- CREATE TABLE producatori_produse_sp AS
-- SELECT pm.*
-- FROM vladd_all.producatori_produse@bd_ro pm
-- WHERE EXISTS (
--   SELECT 1 FROM producatori_sp p WHERE pm.producator_id = p.producator_id
-- )
-- AND EXISTS (
--   SELECT 1 FROM produse_sp m WHERE pm.produs_id = m.produs_id
-- );

create table producatori_produse_sp AS
select * 
from vladd_all.producatori_produse@BD_RO;

--creare tabela categorii_sp ---------------------------------------------------------------------------

-- create table categorii_sp as
-- select a.*
-- from vladd_all.categorii@bd_ro a
-- where exists (select 1 
--    from vladd_all.produse_categorii@bd_ro pc 
--    join produse_sp p on pc.produs_id = p.produs_id
--    where pc.categorie_id = a.categorie_id);

create table categorii_sp as
select *
from vladd_all.categorii@BD_RO;

--creare tabela produse_categorii_sp ---------------------------------------------------------------------------

-- CREATE TABLE produse_categorii_sp AS
-- SELECT pm.*
-- FROM vladd_all.produse_categorii@bd_ro pm
-- WHERE EXISTS (
--   SELECT 1 FROM categorii_sp p WHERE pm.categorie_id = p.categorie_id
-- )
-- AND EXISTS (
--   SELECT 1 FROM produse_sp m WHERE pm.produs_id = m.produs_id
-- );

create table produse_categorii_sp as
select *
from vladd_all.produse_categorii@BD_RO;

--creare tabela resurse_sp ---------------------------------------------------------------------------

-- create table resurse_sp as
-- select a.*
-- from vladd_all.resurse@bd_ro a
-- where exists (select 1 from produse_sp b where a.produs_id = b.produs_id);

--creare tabela livrari_sp ---------------------------------------------------------------------------

create table livrari_sp as
select * --replicare
from vladd_all.livrari@BD_RO;

--creare tabela resurse_ro

create table resurse_sp as
select *
from vladd_all.resurse@BD_RO;

--creare tabela oferte_sp ---------------------------------------------------------------------------

create table oferte_sp as
select *
from vladd_all.oferte@bd_ro;

--creare tabela produse_comenzi_sp ---------------------------------------------------------------------------

CREATE TABLE produse_comenzi_sp AS
SELECT pc.*
FROM vladd_all.produse_comenzi@bd_ro pc
WHERE EXISTS (
  SELECT 1 FROM produse_sp p WHERE pc.produs_id = p.produs_id
)
AND EXISTS (
  SELECT 1 FROM comenzi_sp c WHERE pc.comanda_id = c.comanda_id
);