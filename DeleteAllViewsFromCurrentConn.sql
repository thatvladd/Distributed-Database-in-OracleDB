BEGIN
  FOR rec IN (
    SELECT view_name
      FROM all_views
     WHERE owner = 'VLADD_GLOBAL'
       AND REGEXP_LIKE(view_name, '_GLOBAL$', 'i')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP VIEW vladd_global.' || rec.view_name;
  END LOOP;
END;
/