CREATE PUBLIC DATABASE LINK BD_RO
CONNECT TO vlad
IDENTIFIED BY "1234"
 USING
 '(DESCRIPTION = (ADDRESS_LIST = 
                    (ADDRESS = (PROTOCOL = TCP) 
                    (HOST = localhost) 
                    (PORT = 1521)))
    (CONNECT_DATA = (SERVICE_NAME = modbd1)))';

--conectare de la modbd2(SP) la modbd1(RO) (vali spre vlad)

--test - sunt in SP si vreau sa ma conectez la RO
SELECT * FROM dual@BD_RO;

-- DESC user_tables;
select * from tab@BD_RO;
