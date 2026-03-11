BEGIN
  FOR rec IN (
    SELECT trigger_name
      FROM user_triggers
     WHERE REGEXP_LIKE(trigger_name, '^TRIG_.*_RO$')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP TRIGGER ' || rec.trigger_name;
  END LOOP;
END;
/

BEGIN
  FOR rec IN (
    SELECT trigger_name
      FROM user_triggers
     WHERE REGEXP_LIKE(trigger_name, '^TRIG_.*_SP$')
  ) LOOP
    EXECUTE IMMEDIATE 'DROP TRIGGER ' || rec.trigger_name;
  END LOOP;
END;
/
