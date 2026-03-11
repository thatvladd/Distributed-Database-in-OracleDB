--verificare acces date in ambele scheme de utilizatori
-- select * from vlad.regiuni_ro;
-- select * from vali.regiuni_sp@bd_sp;

-- Regiuni

create or replace view regiuni_global as
select * from vlad.regiuni_ro
union all
select * from vali.regiuni_sp@bd_sp;

-- Orașe
create or replace view orase_global
as
select * from vlad.orase_ro
union all
select * from vali.orase_sp@bd_sp;

-- Locații
create or replace view locatii_global
as
select * from vlad.locatii_ro
union all
select * from vali.locatii_sp@bd_sp;

-- Magazine
create or replace view magazine_global
as
select * from vlad.magazine_ro
union all
select * from vali.magazine_sp@bd_sp;

-- Adrese
create or replace view adrese_global
as
select * from vlad.adrese_ro
union all
select * from vali.adrese_sp@bd_sp;

-- Clienți
create or replace view clienti_global
as
select * from vlad.clienti_ro
union all
select * from vali.clienti_sp@bd_sp;

-- Comenzi
create or replace view comenzi_global
as
select * from vlad.comenzi_ro
union all
select * from vali.comenzi_sp@bd_sp;

-- Plăți
create or replace view plati_global
as
select * from vlad.plati_ro
union all
select * from vali.plati_sp@bd_sp;

-- Facturi
create or replace view facturi_global
as
select * from vlad.facturi_ro
union all
select * from vali.facturi_sp@bd_sp;

-- Producători Magazine
create or replace view producatori_magazine_global
as
select * from vlad.producatori_magazine_ro
union all
select * from vali.producatori_magazine_sp@bd_sp;

-- REPLICARI
-- Producători
create or replace view producatori_global
as
select * from vlad.producatori_ro
union
select * from vali.producatori_sp@bd_sp;

-- Produse
create or replace view produse_global
as
select * from vlad.produse_ro
union
select * from vali.produse_sp@bd_sp;

-- Resurse
create or replace view resurse_global
as
select * from vlad.resurse_ro
union
select * from vali.resurse_sp@bd_sp;

-- Categorii
create or replace view categorii_global
as
select * from vlad.categorii_ro
union
select * from vali.categorii_sp@bd_sp;

-- Livrări (using UNION instead of UNION ALL)
create or replace view livrari_global
as
select * from vlad.livrari_ro
union
select * from vali.livrari_sp@bd_sp;

-- Oferte (using UNION instead of UNION ALL)
create or replace view oferte_global
as
select * from vlad.oferte_ro
union
select * from vali.oferte_sp@bd_sp;

-- Producători Produse
create or replace view producatori_produse_global
as
select * from vlad.producatori_produse_ro
union
select * from vali.producatori_produse_sp@bd_sp;

-- Produse Categorii
create or replace view produse_categorii_global
as
select * from vlad.produse_categorii_ro
union 
select * from vali.produse_categorii_sp@bd_sp;

-- ultimul tabel fragmentat
-- Produse Comenzi
create or replace view produse_comenzi_global
as
select * from vlad.produse_comenzi_ro
union all
select * from vali.produse_comenzi_sp@bd_sp;