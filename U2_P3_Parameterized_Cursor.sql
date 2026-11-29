DECLARE
    CURSOR c_dept IS
        SELECT DISTINCT Dno, Dname FROM STAFF ORDER BY Dno;

    CURSOR c_staff (p_dno NUMBER) IS
        SELECT SName, BasicPay,
               BasicPay + (BasicPay * 0.50 + BasicPay * 0.15 + 500) - BasicPay * 0.10 AS Gross
          FROM STAFF
         WHERE Dno = p_dno;

    v_total_gross NUMBER(12,2);
BEGIN
    FOR d IN c_dept LOOP
        DBMS_OUTPUT.PUT_LINE('Department: ' || d.Dno || ' - ' || d.Dname);
        v_total_gross := 0;

        FOR s IN c_staff(d.Dno) LOOP
            DBMS_OUTPUT.PUT_LINE('   ' || RPAD(s.SName, 15) || ' Basic: ' || s.BasicPay);
            v_total_gross := v_total_gross + s.Gross;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('   Total Gross Pay of dept ' || d.Dno || ' = ' || v_total_gross);
        DBMS_OUTPUT.PUT_LINE('------------------------------------------');
    END LOOP;
END;
/
