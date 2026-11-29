DECLARE
    v_dno  STAFF.Dno%TYPE := &dno;
    v_cnt  NUMBER := 0;

    CURSOR c_staff IS
        SELECT * FROM STAFF WHERE Dno = v_dno;

    DEPT_NOT_AVAILABLE EXCEPTION;
BEGIN
    FOR rec IN c_staff LOOP
        INSERT INTO STAFF_BACKUP
        VALUES (rec.SID, rec.SName, rec.Dno, rec.Dname,
                rec.Gender, rec.Age, rec.BasicPay);
        v_cnt := v_cnt + 1;
    END LOOP;

    IF v_cnt = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(v_cnt || ' record(s) backed up for department ' || v_dno);
EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE('Department ' || v_dno || ' is not available. No records found.');
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('These records already exist in STAFF_BACKUP.');
        ROLLBACK;
END;
/
