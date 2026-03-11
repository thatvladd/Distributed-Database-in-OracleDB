--conexiune la vladd_global

-- View-uri cu UNION ALL
SELECT * FROM regiuni_global;
SELECT * FROM orase_global;
SELECT * FROM locatii_global;
SELECT * FROM adrese_global;
SELECT * FROM clienti_global;
SELECT * FROM producatori_global;
SELECT * FROM produse_global;
SELECT * FROM resurse_global;
SELECT * FROM comenzi_global;
SELECT * FROM plati_global;
SELECT * FROM facturi_global;
SELECT * FROM producatori_magazine_global;
SELECT * FROM producatori_produse_global;
SELECT * FROM produse_categorii_global;
SELECT * FROM produse_comenzi_global;

-- View-uri cu UNION (fără duplicate)
SELECT * FROM categorii_global;
SELECT * FROM livrari_global;
SELECT * FROM oferte_global;
