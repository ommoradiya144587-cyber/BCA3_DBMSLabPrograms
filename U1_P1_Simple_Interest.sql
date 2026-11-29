DECLARE
    v_principal  NUMBER(12,2) := &loan_amount;
    v_rate       NUMBER(5,2)  := &annual_rate;
    v_years      NUMBER(3)    := &years;
    v_interest   NUMBER(12,2);
BEGIN
    v_interest := (v_principal * v_rate * v_years) / 100;

    DBMS_OUTPUT.PUT_LINE('Loan Amount     : ' || v_principal);
    DBMS_OUTPUT.PUT_LINE('Annual Rate (%) : ' || v_rate);
    DBMS_OUTPUT.PUT_LINE('Years           : ' || v_years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest : ' || v_interest);
END;
/
