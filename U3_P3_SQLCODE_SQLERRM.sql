DECLARE
    v_sid   STAFF.SID%TYPE := &sid;
    v_name  STAFF.SName%TYPE;
    v_code  NUMBER;
    v_msg   VARCHAR2(200);
    v_x     NUMBER;
BEGIN
    -- Case 1: error may occur here (invalid SID -> no data found)
    SELECT SName INTO v_name FROM STAFF WHERE SID = v_sid;
    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);

    -- Case 2: deliberate error (division by zero)
    v_x := 10 / 0;
EXCEPTION
    WHEN OTHERS THEN
        v_code := SQLCODE;
        v_msg  := SUBSTR(SQLERRM, 1, 200);
        DBMS_OUTPUT.PUT_LINE('Error Code    : ' || v_code);
        DBMS_OUTPUT.PUT_LINE('Error Message : ' || v_msg);
END;
/
-- Test 1: enter an invalid SID (e.g. 999)  -> SQLCODE = 100
-- Test 2: enter a valid SID (e.g. 101)      -> SQLCODE = -1476 (ZERO_DIVIDE)
