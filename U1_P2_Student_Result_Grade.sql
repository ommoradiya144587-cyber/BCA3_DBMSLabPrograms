DECLARE
    v_id    STUDENT_MARKS.Stud_ID%TYPE := &stud_id;
    v_rec   STUDENT_MARKS%ROWTYPE;
BEGIN
    SELECT * INTO v_rec FROM STUDENT_MARKS WHERE Stud_ID = v_id;

    v_rec.Total      := v_rec.M1 + v_rec.M2 + v_rec.M3 + v_rec.M4 + v_rec.M5;
    v_rec.Percentage := v_rec.Total / 5;     -- 5 subjects, each out of 100

    IF    v_rec.Percentage >= 80 THEN v_rec.Grade := 'Distinction';
    ELSIF v_rec.Percentage >= 60 THEN v_rec.Grade := 'First Class';
    ELSIF v_rec.Percentage >= 50 THEN v_rec.Grade := 'Second Class';
    ELSIF v_rec.Percentage >= 40 THEN v_rec.Grade := 'Pass';
    ELSE                              v_rec.Grade := 'Fail';
    END IF;

    UPDATE STUDENT_MARKS
       SET Total = v_rec.Total,
           Percentage = v_rec.Percentage,
           Grade = v_rec.Grade
     WHERE Stud_ID = v_id;
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Student Name : ' || v_rec.Stud_Name);
    DBMS_OUTPUT.PUT_LINE('Total        : ' || v_rec.Total);
    DBMS_OUTPUT.PUT_LINE('Percentage   : ' || v_rec.Percentage || ' %');
    DBMS_OUTPUT.PUT_LINE('Grade        : ' || v_rec.Grade);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No student found with ID ' || v_id);
END;
/
