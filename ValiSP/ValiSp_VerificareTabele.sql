--verificare tabele SP -- conectat la SP

--verificare regiuni_sp --------------------------------------------------
select * from regiuni_ro@bd_ro
union --elimina randurile duplicate
select * from regiuni_sp;

select * from regiuni_ro@bd_ro
union all--pastreaza randurile duplicate
select * from regiuni_sp;

--completitudinea
select * 
from   vladd_all.regiuni@bd_ro
minus
(select * from regiuni_ro@bd_ro
union all
select * from regiuni_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.regiuni@bd_ro
minus
(select * from regiuni_ro@bd_ro
union all
select * from regiuni_sp);

--b inclus in a
(select * from regiuni_ro@bd_ro
union all
select * from regiuni_sp)
minus
select * 
from   vladd_all.regiuni@bd_ro;

--disjunctie
select * from regiuni_ro@bd_ro
intersect
select * from regiuni_sp;

--verificare orase_sp --------------------------------------------------
select * from orase_ro@bd_ro
union --elimina randurile duplicate
select * from orase_sp;

select * from orase_ro@bd_ro
union all --pastreaza randurile duplicate
select * from orase_sp;

--completitudinea
select * 
from   vladd_all.orase@bd_ro
minus
(select * from orase_ro@bd_ro
union all
select * from orase_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.orase@bd_ro
minus
(select * from orase_ro@bd_ro
union all
select * from orase_sp);

--b inclus in a
(select * from orase_ro@bd_ro
union all
select * from orase_sp)
minus
select * 
from   vladd_all.orase@bd_ro;

--disjunctie
select * from orase_ro@bd_ro
intersect
select * from orase_sp;

--verificare adrese_sp --------------------------------------------------
select * from adrese_ro@bd_ro
union --elimina randurile duplicate
select * from adrese_sp;

select * from adrese_ro@bd_ro
union all --pastreaza randurile duplicate
select * from adrese_sp;

--completitudinea
select * 
from   vladd_all.adrese@bd_ro
minus
(select * from adrese_ro@bd_ro
union all
select * from adrese_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.adrese@bd_ro
minus
(select * from adrese_ro@bd_ro
union all
select * from adrese_sp);

--b inclus in a
(select * from adrese_ro@bd_ro
union all
select * from adrese_sp)
minus
select * 
from   vladd_all.adrese@bd_ro;

--disjunctie
select * from adrese_ro@bd_ro
intersect
select * from adrese_sp;

--verificare clienti_sp --------------------------------------------------
select * from clienti_ro@bd_ro
union --elimina randurile duplicate
select * from clienti_sp;

select * from clienti_ro@bd_ro
union all --pastreaza randurile duplicate
select * from clienti_sp;

--completitudinea
select * 
from   vladd_all.clienti@bd_ro
minus
(select * from clienti_ro@bd_ro
union all
select * from clienti_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.clienti@bd_ro
minus
(select * from clienti_ro@bd_ro
union all
select * from clienti_sp);

--b inclus in a
(select * from clienti_ro@bd_ro
union all
select * from clienti_sp)
minus
select * 
from   vladd_all.clienti@bd_ro;

--disjunctie
select * from clienti_ro@bd_ro
intersect
select * from clienti_sp;

--verificare locatii_sp --------------------------------------------------
select * from locatii_ro@bd_ro
union --elimina randurile duplicate
select * from locatii_sp;

select * from locatii_ro@bd_ro
union all --pastreaza randurile duplicate
select * from locatii_sp;

--completitudinea
select * 
from   vladd_all.locatii@bd_ro
minus
(select * from locatii_ro@bd_ro
union all
select * from locatii_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.locatii@bd_ro
minus
(select * from locatii_ro@bd_ro
union all
select * from locatii_sp);

--b inclus in a
(select * from locatii_ro@bd_ro
union all
select * from locatii_sp)
minus
select * 
from   vladd_all.locatii@bd_ro;

--disjunctie
select * from locatii_ro@bd_ro
intersect
select * from locatii_sp;

--verificare magazine_sp --------------------------------------------------
select * from magazine_ro@bd_ro
union --elimina randurile duplicate
select * from magazine_sp;

select * from magazine_ro@bd_ro
union all --pastreaza randurile duplicate
select * from magazine_sp;

--completitudinea
select * 
from   vladd_all.magazine@bd_ro
minus
(select * from magazine_ro@bd_ro
union all
select * from magazine_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.magazine@bd_ro
minus
(select * from magazine_ro@bd_ro
union all
select * from magazine_sp);

--b inclus in a
(select * from magazine_ro@bd_ro
union all
select * from magazine_sp)
minus
select * 
from   vladd_all.magazine@bd_ro;

--disjunctie
select * from magazine_ro@bd_ro
intersect
select * from magazine_sp;

--verificare facturi_sp --------------------------------------------------
select * from facturi_ro@bd_ro
union --elimina randurile duplicate
select * from facturi_sp;

select * from facturi_ro@bd_ro
union all --pastreaza randurile duplicate
select * from facturi_sp;

--completitudinea
select * 
from   vladd_all.facturi@bd_ro
minus
(select * from facturi_ro@bd_ro
union all
select * from facturi_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.facturi@bd_ro
minus
(select * from facturi_ro@bd_ro
union all
select * from facturi_sp);

--b inclus in a
(select * from facturi_ro@bd_ro
union all
select * from facturi_sp)
minus
select * 
from   vladd_all.facturi@bd_ro;

--disjunctie
select * from facturi_ro@bd_ro
intersect
select * from facturi_sp;

--verificare plati_sp --------------------------------------------------
select * from plati_ro@bd_ro
union --elimina randurile duplicate
select * from plati_sp;

select * from plati_ro@bd_ro
union all --pastreaza randurile duplicate
select * from plati_sp;

--completitudinea
select * 
from   vladd_all.plati@bd_ro
minus
(select * from plati_ro@bd_ro
union all
select * from plati_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.plati@bd_ro
minus
(select * from plati_ro@bd_ro
union all
select * from plati_sp);

--b inclus in a
(select * from plati_ro@bd_ro
union all
select * from plati_sp)
minus
select * 
from   vladd_all.plati@bd_ro;

--disjunctie
select * from plati_ro@bd_ro
intersect
select * from plati_sp;

--verificare comenzi_sp --------------------------------------------------
select * from comenzi_ro@bd_ro
union --elimina randurile duplicate
select * from comenzi_sp;

select * from comenzi_ro@bd_ro
union all --pastreaza randurile duplicate
select * from comenzi_sp;

--completitudinea
select * 
from   vladd_all.comenzi@bd_ro
minus
(select * from comenzi_ro@bd_ro
union all
select * from comenzi_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.comenzi@bd_ro
minus
(select * from comenzi_ro@bd_ro
union all
select * from comenzi_sp);

--b inclus in a
(select * from comenzi_ro@bd_ro
union all
select * from comenzi_sp)
minus
select * 
from   vladd_all.comenzi@bd_ro;

--disjunctie
select * from comenzi_ro@bd_ro
intersect
select * from comenzi_sp;

--verificare produse_comenzi_sp --------------------------------------------------
-- Union (eliminates duplicate rows)
select * from produse_comenzi_ro@bd_ro
union
select * from produse_comenzi_sp;

-- Union all (keeps duplicate rows)
select * from produse_comenzi_ro@bd_ro
union all
select * from produse_comenzi_sp;

-- Completeness check
select * 
from   vladd_all.produse_comenzi@bd_ro
minus
(select * from produse_comenzi_ro@bd_ro
union all
select * from produse_comenzi_sp);

-- Reconstruction
-- a included in b
select * 
from   vladd_all.produse_comenzi@bd_ro
minus
(select * from produse_comenzi_ro@bd_ro
union all
select * from produse_comenzi_sp);

-- b included in a
(select * from produse_comenzi_ro@bd_ro
union all
select * from produse_comenzi_sp)
minus
select * 
from   vladd_all.produse_comenzi@bd_ro;

-- Disjunction
select * from produse_comenzi_ro@bd_ro
intersect
select * from produse_comenzi_sp;

--verificare producatori_magazine_sp --------------------------------------------------
-- Union (eliminates duplicate rows)
select * from producatori_magazine_ro@bd_ro
union
select * from producatori_magazine_sp;

-- Union all (keeps duplicate rows)
select * from producatori_magazine_ro@bd_ro
union all
select * from producatori_magazine_sp;

-- Completeness check
select * 
from   vladd_all.producatori_magazine@bd_ro
minus
(select * from producatori_magazine_ro@bd_ro
union all
select * from producatori_magazine_sp);

-- Reconstruction
-- a included in b
select * 
from   vladd_all.producatori_magazine@bd_ro
minus
(select * from producatori_magazine_ro@bd_ro
union all
select * from producatori_magazine_sp);

-- b included in a
(select * from producatori_magazine_ro@bd_ro
union all
select * from producatori_magazine_sp)
minus
select * 
from   vladd_all.producatori_magazine@bd_ro;

-- Disjunction
select * from producatori_magazine_ro@bd_ro
intersect
select * from producatori_magazine_sp;