DECLARE
    CURSOR c_top3 IS
        SELECT SName, BasicPay
          FROM (SELECT SName, BasicPay FROM STAFF ORDER BY BasicPay DESC)
         WHERE ROWNUM <= 3;
    v_rank NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Top 3 Highest Paid Staff');
    DBMS_OUTPUT.PUT_LINE('-------------------------');
    FOR rec IN c_top3 LOOP
        v_rank := v_rank + 1;
        DBMS_OUTPUT.PUT_LINE(v_rank || '. ' || rec.SName || ' - ' || rec.BasicPay);
    END LOOP;
END;
/
