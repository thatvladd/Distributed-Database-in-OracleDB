CREATE PUBLIC DATABASE LINK BD_SP
CONNECT TO vali
IDENTIFIED BY "1234"
 USING
 '(DESCRIPTION = (ADDRESS_LIST = 
                     (ADDRESS = (PROTOCOL = TCP)
                     (HOST = localhost) 
                     (PORT = 1521)))
    (CONNECT_DATA = (SERVICE_NAME = modbd2)))';

--conectare de la modbd1(RO) la modbd2(SP) (vlad spre vali)

--test - sunt in RO/ALL/GLOBAL si vreau sa ma conectez la SP
SELECT * FROM dual@BD_SP; 

--verificare privilegii vlad
SELECT * FROM user_tab_privs WHERE grantee = 'VLAD';