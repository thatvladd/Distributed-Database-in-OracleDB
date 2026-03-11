BEGIN
  FOR rec IN (
    SELECT synonym_name
      FROM all_synonyms
     WHERE owner = 'VLAD'
       AND REGEXP_LIKE(synonym_name, '_SP$')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP SYNONYM vlad.' || rec.synonym_name;
  END LOOP;
END;
/

BEGIN
  FOR rec IN (
    SELECT synonym_name
      FROM all_synonyms
     WHERE owner = 'VALI'
       AND REGEXP_LIKE(synonym_name, '_RO$')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP SYNONYM vali.' || rec.synonym_name;
  END LOOP;
END;
/