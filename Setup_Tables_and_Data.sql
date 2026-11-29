SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    Stud_ID     NUMBER(5) PRIMARY KEY,
    Stud_Name   VARCHAR2(50),
    M1          NUMBER(3),
    M2          NUMBER(3),
    M3          NUMBER(3),
    M4          NUMBER(3),
    M5          NUMBER(3),
    Total       NUMBER(4),
    Percentage  NUMBER(5,2),
    Grade       VARCHAR2(15)
);

CREATE TABLE STAFF (
    SID       NUMBER(5) PRIMARY KEY,
    SName     VARCHAR2(50),
    Dno       NUMBER(3),
    Dname     VARCHAR2(30),
    Gender    CHAR(1),
    Age       NUMBER(3),
    BasicPay  NUMBER(10,2)
);

-- Same structure as STAFF
CREATE TABLE STAFF_BACKUP AS SELECT * FROM STAFF WHERE 1 = 0;
CREATE TABLE NEWSTAFF     AS SELECT * FROM STAFF WHERE 1 = 0;

INSERT INTO STUDENT_MARKS (Stud_ID, Stud_Name, M1, M2, M3, M4, M5)
VALUES (1, 'Rahul Patel', 78, 85, 90, 66, 72);
INSERT INTO STUDENT_MARKS (Stud_ID, Stud_Name, M1, M2, M3, M4, M5)
VALUES (2, 'Priya Shah', 45, 52, 38, 60, 49);

INSERT INTO STAFF VALUES (101, 'Amit Mehta',   10, 'Computer', 'M', 35, 40000);
INSERT INTO STAFF VALUES (102, 'Neha Desai',   10, 'Computer', 'F', 29, 35000);
INSERT INTO STAFF VALUES (103, 'Kiran Joshi',  20, 'Maths',    'M', 41, 50000);
INSERT INTO STAFF VALUES (104, 'Sneha Trivedi',20, 'Maths',    'F', 33, 45000);
INSERT INTO STAFF VALUES (105, 'Raj Vyas',     30, 'Physics',  'M', 38, 30000);
COMMIT;
