CREATE OR REPLACE FUNCTION SQUARE_NUM (p_num IN NUMBER)
RETURN NUMBER IS
BEGIN
    RETURN p_num * p_num;
END SQUARE_NUM;
/

-- (a) Execute using a separate PL/SQL block
DECLARE
    v_n   NUMBER := &number;
    v_sq  NUMBER;
BEGIN
    v_sq := SQUARE_NUM(v_n);
    DBMS_OUTPUT.PUT_LINE('Square of ' || v_n || ' = ' || v_sq);
END;
/

-- (b) Execute on the command line
VARIABLE g_result NUMBER;
EXEC :g_result := SQUARE_NUM(7);
PRINT g_result;

-- (c) Or directly with SELECT
SELECT SQUARE_NUM(9) AS SQUARE FROM DUAL;
