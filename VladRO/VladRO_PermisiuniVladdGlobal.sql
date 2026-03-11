BEGIN
  FOR r IN (SELECT table_name FROM all_tables WHERE owner = 'VLAD') LOOP
    EXECUTE IMMEDIATE 'GRANT SELECT, INSERT, UPDATE, DELETE ON vlad.' || r.table_name || ' TO vladd_global';
  END LOOP;
END;
/

BEGIN
  FOR r IN (SELECT table_name FROM all_tables WHERE owner = 'VLAD') LOOP
    EXECUTE IMMEDIATE 'REVOKE SELECT, INSERT, UPDATE, DELETE ON vlad.' || r.table_name || ' FROM vladd_global';
  END LOOP;
END;
/

select * from vladd_all.regiuni; -- nu putem vedea in tabelele lui vladd_all
select * from vlad.regiuni_ro; -- putem vedea in tabelele lui vlad
select * from vali.regiuni_sp@bd_sp; -- din vladd_global

BEGIN
  FOR r IN (
    SELECT sequence_name
      FROM all_sequences
     WHERE sequence_owner = 'VLAD'
  ) LOOP
    EXECUTE IMMEDIATE 
      'GRANT SELECT ON vlad.' || r.sequence_name || ' TO vladd_global';
  END LOOP;
END;
/

SELECT vali.sec_orase_sp.nextval@BD_SP FROM dual; --am acces si la vali
select vlad.sec_orase_ro.nextval from dual; 
select sequence_name from all_sequences where SUBSTR(sequence_name, 1, 4) = 'SEC_'; --si la vlad
-- seelct max(id)+2