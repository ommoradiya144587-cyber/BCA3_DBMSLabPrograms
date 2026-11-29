CREATE OR REPLACE PROCEDURE INC_BASICPAY (
    p_dno     IN STAFF.Dno%TYPE,
    p_percent IN NUMBER
) IS
BEGIN
    UPDATE STAFF
       SET BasicPay = BasicPay + (BasicPay * p_percent / 100)
     WHERE Dno = p_dno;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No staff found in department ' || p_dno);
    ELSE
        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' record(s) updated by ' || p_percent || '%.');
        COMMIT;
    END IF;
END INC_BASICPAY;
/

-- Calling the procedure
BEGIN
    INC_BASICPAY(&dno, &percent);
END;
/
