--verificare tabele RO - conectat la RO

--verificare regiuni_ro --------------------------------------------------

select * from regiuni_ro
union --elimina randurile duplicate
select * from regiuni_sp@bd_sp;

select * from regiuni_ro
union --pastreaza randurile duplicate
select * from regiuni_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.regiuni
minus
(select * from regiuni_ro
union all
select * from regiuni_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.regiuni
minus
(select * from regiuni_ro
union all
select * from regiuni_sp@bd_sp);

--b inclus in a
(select * from regiuni_ro
union all
select * from regiuni_sp@bd_sp)
minus
select * 
from   vladd_all.regiuni;

--disjunctie
select * from regiuni_ro
intersect
select * from regiuni_sp@bd_sp;

--verificare orase_ro --------------------------------------------------

select * from orase_ro
union --elimina randurile duplicate
select * from orase_sp@bd_sp;

select * from orase_ro
union --pastreaza randurile duplicate
select * from orase_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.orase
minus
(select * from orase_ro
union all
select * from orase_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.orase
minus
(select * from orase_ro
union all
select * from orase_sp@bd_sp);

--b inclus in a
(select * from orase_ro
union all
select * from orase_sp@bd_sp)
minus
select * 
from   vladd_all.orase;

--disjunctie
select * from orase_ro
intersect
select * from orase_sp@bd_sp;

--verificare adrese_ro --------------------------------------------------
select * from adrese_ro
union --elimina randurile duplicate
select * from adrese_sp@bd_sp;

select * from adrese_ro
union all --pastreaza randurile duplicate
select * from adrese_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.adrese
minus
(select * from adrese_ro
union all
select * from adrese_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.adrese
minus
(select * from adrese_ro
union all
select * from adrese_sp@bd_sp);

--b inclus in a
(select * from adrese_ro
union all
select * from adrese_sp@bd_sp)
minus
select * 
from   vladd_all.adrese;

--disjunctie
select * from adrese_ro
intersect
select * from adrese_sp@bd_sp;

--verificare clienti_ro --------------------------------------------------
select * from clienti_ro
union --elimina randurile duplicate
select * from clienti_sp@bd_sp;

select * from clienti_ro
union all --pastreaza randurile duplicate
select * from clienti_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.clienti
minus
(select * from clienti_ro
union all
select * from clienti_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.clienti
minus
(select * from clienti_ro
union all
select * from clienti_sp@bd_sp);

--b inclus in a
(select * from clienti_ro
union all
select * from clienti_sp@bd_sp)
minus
select * 
from   vladd_all.clienti;

--disjunctie
select * from clienti_ro
intersect
select * from clienti_sp@bd_sp;

--verificare locatii_ro --------------------------------------------------
select * from locatii_ro
union --elimina randurile duplicate
select * from locatii_sp@bd_sp;

select * from locatii_ro
union all --pastreaza randurile duplicate
select * from locatii_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.locatii
minus
(select * from locatii_ro
union all
select * from locatii_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.locatii
minus
(select * from locatii_ro
union all
select * from locatii_sp@bd_sp);

--b inclus in a
(select * from locatii_ro
union all
select * from locatii_sp@bd_sp)
minus
select * 
from   vladd_all.locatii;

--disjunctie
select * from locatii_ro
intersect
select * from locatii_sp@bd_sp;

--verificare magazine_ro --------------------------------------------------
select * from magazine_ro
union --elimina randurile duplicate
select * from magazine_sp@bd_sp;

select * from magazine_ro
union all --pastreaza randurile duplicate
select * from magazine_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.magazine
minus
(select * from magazine_ro
union all
select * from magazine_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.magazine
minus
(select * from magazine_ro
union all
select * from magazine_sp@bd_sp);

--b inclus in a
(select * from magazine_ro
union all
select * from magazine_sp@bd_sp)
minus
select * 
from   vladd_all.magazine;

--disjunctie
select * from magazine_ro
intersect
select * from magazine_sp@bd_sp;

--verificare facturi_ro --------------------------------------------------
select * from facturi_ro
union --elimina randurile duplicate
select * from facturi_sp@bd_sp;

select * from facturi_ro
union all --pastreaza randurile duplicate
select * from facturi_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.facturi
minus
(select * from facturi_ro
union all
select * from facturi_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.facturi
minus
(select * from facturi_ro
union all
select * from facturi_sp@bd_sp);

--b inclus in a
(select * from facturi_ro
union all
select * from facturi_sp@bd_sp)
minus
select * 
from   vladd_all.facturi;

--disjunctie
select * from facturi_ro
intersect
select * from facturi_sp@bd_sp;

--verificare plati_sp --------------------------------------------------
select * from plati_ro
union --elimina randurile duplicate
select * from plati_sp@bd_sp;

select * from plati_ro
union all --pastreaza randurile duplicate
select * from plati_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.plati
minus
(select * from plati_ro
union all
select * from plati_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.plati
minus
(select * from plati_ro
union all
select * from plati_sp@bd_sp);

--b inclus in a
(select * from plati_ro
union all
select * from plati_sp@bd_sp)
minus
select * 
from   vladd_all.plati;

--disjunctie
select * from plati_ro
intersect
select * from plati_sp@bd_sp;

--verificare comenzi_ro --------------------------------------------------
select * from comenzi_ro
union --elimina randurile duplicate
select * from comenzi_sp@bd_sp;

select * from comenzi_ro
union all --pastreaza randurile duplicate
select * from comenzi_sp@bd_sp;

--completitudinea
select * 
from   vladd_all.comenzi
minus
(select * from comenzi_ro
union all
select * from comenzi_sp@bd_sp);

--reconstructie
--a inclus in b
select * 
from   vladd_all.comenzi
minus
(select * from comenzi_ro
union all
select * from comenzi_sp@bd_sp);

--b inclus in a
(select * from comenzi_ro
union all
select * from comenzi_sp@bd_sp)
minus
select * 
from   vladd_all.comenzi;

--disjunctie
select * from comenzi_ro
intersect
select * from comenzi_sp@bd_sp;


--verificare produse_comenzi_sp --------------------------------------------------
-- Union (eliminates duplicate rows)
select * from produse_comenzi_ro
union
select * from produse_comenzi_sp@bd_sp;

-- Union all (keeps duplicate rows)
select * from produse_comenzi_ro
union all
select * from produse_comenzi_sp@bd_sp;

-- Completeness check
select * 
from   vladd_all.produse_comenzi
minus
(select * from produse_comenzi_ro
union all
select * from produse_comenzi_sp@bd_sp);

-- Reconstruction
-- a included in b
select * 
from   vladd_all.produse_comenzi
minus
(select * from produse_comenzi_ro
union all
select * from produse_comenzi_sp@bd_sp);

-- b included in a
(select * from produse_comenzi_ro
union all
select * from produse_comenzi_sp@bd_sp)
minus
select * 
from   vladd_all.produse_comenzi;

-- Disjunction
select * from produse_comenzi_ro
intersect
select * from produse_comenzi_sp@bd_sp;

--verificare producatori_magazine_sp --------------------------------------------------
-- Union (eliminates duplicate rows)
select * from producatori_magazine_ro
union
select * from producatori_magazine_sp@bd_sp;

-- Union all (keeps duplicate rows)
select * from producatori_magazine_ro
union all
select * from producatori_magazine_sp@bd_sp;

-- Completeness check
select * 
from   vladd_all.producatori_magazine
minus
(select * from producatori_magazine_ro
union all
select * from producatori_magazine_sp@bd_sp);

-- Reconstruction
-- a included in b
select * 
from   vladd_all.producatori_magazine
minus
(select * from producatori_magazine_ro
union all
select * from producatori_magazine_sp@bd_sp);

-- b included in a
(select * from producatori_magazine_ro
union all
select * from producatori_magazine_sp@bd_sp)
minus
select * 
from   vladd_all.producatori_magazine;

-- Disjunction
select * from producatori_magazine_ro
intersect
select * from producatori_magazine_sp@bd_sp;