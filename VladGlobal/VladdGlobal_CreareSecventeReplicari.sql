-- Secvente globale pentru relatii replicate
CREATE SEQUENCE sec_oferte_global
    INCREMENT BY 1
    START WITH 4
    NOCYCLE;

CREATE SEQUENCE sec_producatori_global
    INCREMENT BY 1
    START WITH 11 
    NOCYCLE;

CREATE SEQUENCE sec_produse_global
    INCREMENT BY 1
    START WITH 50 
    NOCYCLE;

CREATE SEQUENCE sec_producatori_produse_global
    INCREMENT BY 2
    START WITH 50 
    NOCYCLE;

CREATE SEQUENCE sec_categorii_global
    INCREMENT BY 1
    START WITH 11
    NOCYCLE;

CREATE SEQUENCE sec_produse_categorii_global
    INCREMENT BY 1
    START WITH 54 
    NOCYCLE;

CREATE SEQUENCE sec_resurse_global
    INCREMENT BY 2
    START WITH 50 
    NOCYCLE;

CREATE SEQUENCE sec_livrari_global
    INCREMENT BY 1
    START WITH 4 
    NOCYCLE;