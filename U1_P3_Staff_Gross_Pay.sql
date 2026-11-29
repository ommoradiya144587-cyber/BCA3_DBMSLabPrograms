DECLARE
    v_sid      STAFF.SID%TYPE := &sid;
    v_name     STAFF.SName%TYPE;
    v_basic    STAFF.BasicPay%TYPE;
    v_da       NUMBER(10,2);
    v_hra      NUMBER(10,2);
    v_medical  CONSTANT NUMBER(10,2) := 500;
    v_pf       NUMBER(10,2);
    v_gross    NUMBER(10,2);
BEGIN
    SELECT SName, BasicPay INTO v_name, v_basic
      FROM STAFF WHERE SID = v_sid;

    v_da    := v_basic * 0.50;
    v_hra   := v_basic * 0.15;
    v_pf    := v_basic * 0.10;
    v_gross := v_basic + (v_da + v_hra + v_medical) - v_pf;

    DBMS_OUTPUT.PUT_LINE('Name      : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Basic Pay : ' || v_basic);
    DBMS_OUTPUT.PUT_LINE('DA        : ' || v_da);
    DBMS_OUTPUT.PUT_LINE('HRA       : ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('Medical   : ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF        : ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay : ' || v_gross);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID ' || v_sid || ' not found.');
END;
/
