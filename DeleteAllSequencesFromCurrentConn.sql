BEGIN
  FOR rec IN (
    SELECT sequence_name
      FROM user_sequences
     WHERE REGEXP_LIKE(sequence_name, '^SEC_.*_RO$', 'i')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || rec.sequence_name;
  END LOOP;
  
  DBMS_OUTPUT.PUT_LINE('Ștergerea secvențelor finalizată.');
END;
/

BEGIN
  FOR rec IN (
    SELECT sequence_name
      FROM user_sequences
     WHERE REGEXP_LIKE(sequence_name, '^SEC_.*_SP$', 'i')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || rec.sequence_name;
  END LOOP;
  
  DBMS_OUTPUT.PUT_LINE('Ștergerea secvențelor finalizată.');
END;
/