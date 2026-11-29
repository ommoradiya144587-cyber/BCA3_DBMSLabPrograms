CREATE OR REPLACE PROCEDURE SEARCH_STAFF (
    p_sid   IN  STAFF.SID%TYPE,
    p_name  OUT STAFF.SName%TYPE
) IS
BEGIN
    SELECT SName INTO p_name FROM STAFF WHERE SID = p_sid;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Staff ID ' || p_sid || ' not found in the table.');
END SEARCH_STAFF;
/

-- PL/SQL block to call SEARCH_STAFF
DECLARE
    v_sid   STAFF.SID%TYPE := &sid;
    v_name  STAFF.SName%TYPE;
BEGIN
    SEARCH_STAFF(v_sid, v_name);
    DBMS_OUTPUT.PUT_LINE('Staff found: ' || v_name);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/
