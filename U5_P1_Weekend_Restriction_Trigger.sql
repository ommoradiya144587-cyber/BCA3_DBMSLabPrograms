CREATE OR REPLACE TRIGGER TRG_STAFF_WEEKEND
BEFORE INSERT OR UPDATE OR DELETE ON STAFF
BEGIN
    IF TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT', 'SUN') THEN
        RAISE_APPLICATION_ERROR(-20010,
            'Access to STAFF table is not allowed on weekends.');
    END IF;
END;
/

-- NOTE: On Saturday/Sunday this trigger blocks all changes to STAFF.
-- To test the other triggers on a weekend, disable it first:
--   ALTER TRIGGER TRG_STAFF_WEEKEND DISABLE;
-- and enable again afterwards:
--   ALTER TRIGGER TRG_STAFF_WEEKEND ENABLE;
