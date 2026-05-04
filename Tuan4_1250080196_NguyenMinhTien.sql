CREATE TABLE course (
    courseno NUMBER PRIMARY KEY,
    description VARCHAR2(100),
    cost NUMBER,
    prerequisite NUMBER,
    created_by VARCHAR2(30),
    created_date DATE,
    modified_by VARCHAR2(30),
    modified_date DATE,
    CONSTRAINT fk_course_pre FOREIGN KEY (prerequisite)
        REFERENCES course(courseno)
);

CREATE TABLE instructor (
    instructorid NUMBER PRIMARY KEY,
    firstname VARCHAR2(50),
    lastname VARCHAR2(50),
    created_by VARCHAR2(30),
    created_date DATE,
    modified_by VARCHAR2(30),
    modified_date DATE
);

CREATE TABLE student (
    studentid NUMBER PRIMARY KEY,
    firstname VARCHAR2(50),
    lastname VARCHAR2(50),
    address VARCHAR2(100),
    registrationdate DATE,
    createdby VARCHAR2(30),
    createddate DATE,
    modifiedby VARCHAR2(30),
    modifieddate DATE
);

CREATE TABLE class (
    classid NUMBER PRIMARY KEY,
    courseno NUMBER,
    classno NUMBER,
    startdatetime DATE,
    instructorid NUMBER,
    capacity NUMBER,
    created_by VARCHAR2(30),
    created_date DATE,
    modified_by VARCHAR2(30),
    modified_date DATE,
    FOREIGN KEY (courseno) REFERENCES course(courseno),
    FOREIGN KEY (instructorid) REFERENCES instructor(instructorid)
);

CREATE TABLE enrollment (
    studentid NUMBER,
    classid NUMBER,
    enrolldate DATE,
    finalgrade NUMBER,
    createdby VARCHAR2(30),
    createddate DATE,
    modifiedby VARCHAR2(30),
    modifieddate DATE,
    PRIMARY KEY (studentid, classid),
    FOREIGN KEY (studentid) REFERENCES student(studentid),
    FOREIGN KEY (classid) REFERENCES class(classid)
);

CREATE TABLE grade (
    studentid NUMBER,
    classid NUMBER,
    grade NUMBER,
    comments VARCHAR2(200),
    created_by VARCHAR2(30),
    created_date DATE,
    modified_by VARCHAR2(30),
    modified_date DATE,
    PRIMARY KEY (studentid, classid),
    FOREIGN KEY (studentid, classid)
        REFERENCES enrollment(studentid, classid)
);

INSERT INTO course VALUES (10,'DB',500,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (20,'Java',600,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (30,'Python',550,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (40,'Web',650,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (50,'AI',800,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (60,'ML',900,50,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (70,'Data Mining',750,10,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (80,'Cloud',700,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (90,'Security',720,NULL,NULL,NULL,NULL,NULL);
INSERT INTO course VALUES (100,'Network',680,NULL,NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (1,'An','Nguyen',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (2,'Binh','Tran',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (3,'Cuong','Le',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (4,'Dung','Pham',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (5,'Huy','Hoang',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (6,'Khanh','Vu',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (7,'Long','Do',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (8,'Minh','Ngo',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (9,'Nam','Bui',NULL,NULL,NULL,NULL);
INSERT INTO instructor VALUES (10,'Phong','Dang',NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (101,'Nam','Nguyen','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (102,'Lan','Tran','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (103,'Minh','Le','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (104,'Hoa','Pham','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (105,'Tuan','Vo','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (106,'Mai','Ho','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (107,'Kiet','Do','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (108,'Vy','Nguyen','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (109,'Trang','Tran','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO student VALUES (110,'Phuc','Le','HCM',SYSDATE,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (1,10,1,SYSDATE,1,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (2,20,1,SYSDATE,1,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (3,30,1,SYSDATE,2,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (4,40,1,SYSDATE,2,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (5,50,1,SYSDATE,3,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (6,60,1,SYSDATE,4,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (7,70,1,SYSDATE,5,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (8,80,1,SYSDATE,6,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (9,90,1,SYSDATE,7,30,NULL,NULL,NULL,NULL);
INSERT INTO class VALUES (10,100,1,SYSDATE,8,30,NULL,NULL,NULL,NULL);
-- SV 101 h?c 3 l?p (test trigger)
INSERT INTO enrollment VALUES (101,1,SYSDATE,95,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (101,2,SYSDATE,85,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (101,3,SYSDATE,75,NULL,NULL,NULL,NULL);

-- SV khác
INSERT INTO enrollment VALUES (102,1,SYSDATE,60,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (103,2,SYSDATE,50,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (104,3,SYSDATE,40,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (105,4,SYSDATE,90,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (106,5,SYSDATE,88,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (107,6,SYSDATE,77,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (108,7,SYSDATE,66,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (109,8,SYSDATE,55,NULL,NULL,NULL,NULL);
INSERT INTO enrollment VALUES (110,9,SYSDATE,45,NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (101,1,95,'Good',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (101,2,85,'Good',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (102,1,60,'Avg',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (103,2,50,'Pass',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (104,3,40,'Weak',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (105,4,90,'Excellent',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (106,5,88,'Good',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (107,6,77,'Good',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (108,7,66,'Avg',NULL,NULL,NULL,NULL);
INSERT INTO grade VALUES (109,8,55,'Pass',NULL,NULL,NULL,NULL);
COMMIT;


CREATE TABLE Cau1 ( 
ID NUMBER, 
NAME VARCHAR2(20) 
);

CREATE SEQUENCE Cau1Seq 
START WITH 5 
INCREMENT BY 5;


SET SERVEROUTPUT ON; 
DECLARE 
   v_name VARCHAR2(50); 
   v_id NUMBER; 
BEGIN
   DBMS_OUTPUT.PUT_LINE('===== USER: ' || USER || ' =====');
-- [d] Them sinh vien dang ki nhieu mon nhat 
   SELECT firstname || ' ' || lastname 
   INTO v_name 
   FROM student 
   WHERE studentid = ( 
         SELECT studentid FROM enrollment 
         GROUP BY studentid 
         HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM enrollment GROUP BY studentid) 
         FETCH FIRST 1 ROWS ONLY 
   ); 
   INSERT INTO Cau1 (ID, NAME) 
   VALUES (Cau1Seq.NEXTVAL, v_name); 
   SAVEPOINT sp_a; -- Savepoint A 
   -- [e] Them sinh vien dang ki it mon nhat 
   SELECT firstname || ' ' || lastname 
   INTO v_name 
   FROM student 
   WHERE studentid = ( 
         SELECT studentid FROM enrollment 
         GROUP BY studentid 
         HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM enrollment GROUP BY studentid) 
         FETCH FIRST 1 ROWS ONLY 
   ); 
   INSERT INTO Cau1 (ID, NAME) 
   VALUES (Cau1Seq.NEXTVAL, v_name); 
   SAVEPOINT sp_b; -- Savepoint B 
   -- [f] Them giao vien day nhieu lop nhat 
   SELECT i.firstname || ' ' || i.lastname 
   INTO v_name 
   FROM instructor i 
   WHERE i.instructorid = ( 
        SELECT instructorid FROM class 
        GROUP BY instructorid 
        HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid) 
        FETCH FIRST 1 ROWS ONLY 
   ); 
    INSERT INTO Cau1 (ID, NAME) 
    VALUES (Cau1Seq.NEXTVAL, v_name); 
    SAVEPOINT sp_c; -- Savepoint C 
    -- [g] SELECT INTO: lay ID cua giao vien vua them vao bien v_id SELECT ID INTO v_id 
    Select ID into v_id
    FROM Cau1 
    WHERE NAME = v_name; 
    DBMS_OUTPUT.PUT_LINE('ID giao vien nhieu lop: ' || v_id); 
    -- [h] Rollback giao vien nhieu lop (ve Savepoint B) 
    ROLLBACK TO sp_b; 
    -- [i] Them giao vien it lop nhat, dung v_id da luu 
    SELECT i.firstname || ' ' || i.lastname 
    INTO v_name 
    FROM instructor i 
    WHERE i.instructorid = ( 
         SELECT instructorid FROM class 
         GROUP BY instructorid 
         HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM class GROUP BY instructorid) 
         FETCH FIRST 1 ROWS ONLY 
     ); 
    INSERT INTO Cau1 (ID, NAME) 
    VALUES (v_id, v_name); -- Dung v_id (khong phai sequence) 
    -- [j] Them lai giao vien nhieu lop, dung sequence 
     SELECT i.firstname || ' ' || i.lastname 
     INTO v_name 
     FROM instructor i 
     WHERE i.instructorid = ( 
          SELECT instructorid FROM class 
          GROUP BY instructorid 
          HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid) 
          FETCH FIRST 1 ROWS ONLY 
      ); 
      INSERT INTO Cau1 (ID, NAME) 
      VALUES (Cau1Seq.NEXTVAL, v_name); -- Dung sequence 
      COMMIT; 
      DBMS_OUTPUT.PUT_LINE('Hoan tat! Kiem tra: SELECT * FROM Cau1;'); 
EXCEPTION 
      WHEN NO_DATA_FOUND THEN 
           DBMS_OUTPUT.PUT_LINE('Loi: Khong tim thay du lieu!'); 
           ROLLBACK; 
      WHEN OTHERS THEN 
           DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM); 
           ROLLBACK; 
END; 
/ 




SET SERVEROUTPUT ON; 
DECLARE 
v_sid NUMBER := &ma_sinh_vien; 
v_fname VARCHAR2(25) := '&ho_sinh_vien'; 
v_lname VARCHAR2(25) := '&ten_sinh_vien'; 
v_addr VARCHAR2(50) := '&dia_chi'; 
v_found VARCHAR2(50); 
v_classes NUMBER; 
BEGIN 
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Thu tim sinh vien theo ma vua nhap 
SELECT firstname || ' ' || lastname 
INTO v_found 
FROM student 
WHERE studentid = v_sid; 
-- Neu tim thay: dem so lop dang hoc 
SELECT COUNT(*) 
INTO v_classes 
FROM enrollment 
WHERE studentid = v_sid; 
DBMS_OUTPUT.PUT_LINE('Ho ten: ' || v_found); 
DBMS_OUTPUT.PUT_LINE('So lop dang hoc: ' || v_classes); 

EXCEPTION 
WHEN NO_DATA_FOUND THEN 
-- Sinh vien chua ton tai: them moi 
DBMS_OUTPUT.PUT_LINE('Sinh vien chua ton tai. Dang them moi...'); INSERT INTO student (studentid, firstname, lastname, address, 
registrationdate, createdby, createddate, 
modifiedby, modifieddate) 
VALUES (v_sid, v_fname, v_lname, v_addr, 
SYSDATE, USER, SYSDATE, USER, SYSDATE); 
COMMIT; 
DBMS_OUTPUT.PUT_LINE('Da them sinh vien moi: ' || v_fname || ' ' || v_lname); 
END; 
/ 

SET SERVEROUTPUT ON; 
DECLARE 
v_instructor_id NUMBER := &ma_giao_vien; 
v_so_lop NUMBER; 
BEGIN 
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Dem so lop giao vien dang day 
SELECT COUNT(*) 
INTO v_so_lop 
 FROM class 
WHERE instructorid = v_instructor_id; 
-- Phan nhanh theo ket qua 
IF v_so_lop >= 5 THEN 
DBMS_OUTPUT.PUT_LINE('Giao vien nay nen nghi ngoi!'); 
ELSE 
DBMS_OUTPUT.PUT_LINE('So lop giao vien dang day: ' || v_so_lop); END IF; 
EXCEPTION 
WHEN NO_DATA_FOUND THEN 
DBMS_OUTPUT.PUT_LINE('Khong tim thay giao vien co ma: ' || 
v_instructor_id); 
END; 
/ 



SET SERVEROUTPUT ON; 
DECLARE 
v_sid NUMBER := &ma_sinh_vien; 
v_cid NUMBER := &ma_lop; 
v_score NUMBER; 
v_grade VARCHAR2(2); 
v_check NUMBER; 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Kiem tra sinh vien ton tai 
SELECT COUNT(*) INTO v_check 
FROM student WHERE studentid = v_sid; 
 IF v_check = 0 THEN 
DBMS_OUTPUT.PUT_LINE('Loi: Ma sinh vien ' || v_sid || ' khong ton tai!'); 
RETURN; 
END IF; 
-- Kiem tra lop ton tai 
SELECT COUNT(*) INTO v_check 
FROM class WHERE classid = v_cid; 
IF v_check = 0 THEN 
DBMS_OUTPUT.PUT_LINE('Loi: Ma lop ' || v_cid || ' khong ton tai!'); RETURN; 
END IF; 
-- Lay diem cua sinh vien trong lop 
SELECT finalgrade 
INTO v_score 
FROM enrollment 
WHERE studentid = v_sid AND classid = v_cid; 
-- Quy doi diem so sang diem chu bang CASE 
CASE 
WHEN v_score >= 90 THEN v_grade := 'A'; 
WHEN v_score >= 80 THEN v_grade := 'B'; 
WHEN v_score >= 70 THEN v_grade := 'C'; 
WHEN v_score >= 50 THEN v_grade := 'D'; 
ELSE v_grade := 'F'; 
END CASE; 
DBMS_OUTPUT.PUT_LINE('Diem so: ' || v_score || ' -> Diem chu: ' || v_grade); 
EXCEPTION 
WHEN NO_DATA_FOUND THEN 
DBMS_OUTPUT.PUT_LINE('Sinh vien chua dang ky lop nay hoac chua co diem!'); 
END; 
/


SET SERVEROUTPUT ON; 
DECLARE 
-- Cursor 1: Duyet tung mon hoc 
CURSOR cur_course IS 
SELECT courseno, description 
FROM course 
ORDER BY courseno; 
-- Cursor 2: Lay lop hoc cua mot mon (co doi so) 
CURSOR cur_class (p_courseno NUMBER) IS 
SELECT c.classno, 
COUNT(e.studentid) AS so_sv 
FROM class c 
LEFT JOIN enrollment e ON c.classid = e.classid 
WHERE c.courseno = p_courseno 
GROUP BY c.classno 
ORDER BY c.classno; 
v_courseno course.courseno%TYPE; 
v_desc course.description%TYPE; 
v_classno class.classno%TYPE; 
v_count NUMBER; 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Duyet cursor ngoai: tung mon hoc 
OPEN cur_course; 
LOOP 
FETCH cur_course INTO v_courseno, v_desc; 
EXIT WHEN cur_course%NOTFOUND; 
-- In ten mon hoc 
DBMS_OUTPUT.PUT_LINE(v_courseno || ' ' || v_desc); 
-- Mo cursor trong voi doi so la ma mon hoc hien tai 
OPEN cur_class(v_courseno); 
LOOP 
FETCH cur_class INTO v_classno, v_count; 
EXIT WHEN cur_class%NOTFOUND; 
DBMS_OUTPUT.PUT_LINE('Lop: ' || v_classno || 
' co so luong sinh vien dang ki: ' || 
v_count); 
END LOOP; 
CLOSE cur_class; 
END LOOP; 
CLOSE cur_course; 
EXCEPTION 
WHEN OTHERS THEN 
IF cur_course%ISOPEN THEN CLOSE cur_course; END IF; 
 IF cur_class%ISOPEN THEN CLOSE cur_class; END IF; 
DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM); 
END; 
/ 

CREATE OR REPLACE PROCEDURE find_sname 
(i_student_id IN student.studentid%TYPE, 
o_first_name OUT student.firstname%TYPE, 
o_last_name OUT student.lastname%TYPE) 
IS 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
SELECT firstname, lastname 
INTO o_first_name, o_last_name 
FROM student 
WHERE studentid = i_student_id; 
EXCEPTION 
WHEN NO_DATA_FOUND THEN 
o_first_name := NULL; 
o_last_name := NULL; 
DBMS_OUTPUT.PUT_LINE('Khong tim thay sinh vien ID: ' || 
i_student_id); 
END find_sname; 
/

SET SERVEROUTPUT ON;

DECLARE
    v_first student.firstname%TYPE;
    v_last  student.lastname%TYPE;
BEGIN
    

    find_sname(101, v_first, v_last);

    DBMS_OUTPUT.PUT_LINE('Ho ten: ' || v_first || ' ' || v_last);
END;
/

SET SERVEROUTPUT ON;

DECLARE
    v_first student.firstname%TYPE;
    v_last  student.lastname%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('USER: ' || USER);

    find_sname(999, v_first, v_last);

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_first || ' ' || v_last);
END;
/

CREATE OR REPLACE PROCEDURE print_student_name 
(i_student_id IN student.studentid%TYPE) 
IS 
v_first student.firstname%TYPE; 
v_last student.lastname%TYPE; 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Goi thu tuc find_sname da co san 
find_sname(i_student_id, v_first, v_last); 
IF v_first IS NOT NULL OR v_last IS NOT NULL THEN 
DBMS_OUTPUT.PUT_LINE('Ho ten sinh vien: ' || v_first || ' ' || 
v_last); 
END IF; 
END print_student_name; 
/ 
-- Goi thu tuc de kiem tra: 
BEGIN 
print_student_name(101); 
END; 
/


CREATE OR REPLACE PROCEDURE Discount 
IS 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
FOR rec IN ( 
SELECT c.courseno, c.description, c.cost 
FROM course c 
 WHERE (SELECT COUNT(*) FROM enrollment e 
JOIN class cl ON e.classid = cl.classid 
WHERE cl.courseno = c.courseno) > 15 
) LOOP 
-- Giam gia 5% 
UPDATE course 
SET cost = cost * 0.95 
WHERE courseno = rec.courseno; 
DBMS_OUTPUT.PUT_LINE('Da giam gia mon hoc: ' || rec.description || ' | Gia cu: ' || rec.cost 
|| ' | Gia moi: ' || ROUND(rec.cost * 0.95, 2)); 
END LOOP; 
COMMIT; 
DBMS_OUTPUT.PUT_LINE('Hoan tat giam gia.'); 
EXCEPTION 
WHEN OTHERS THEN 
ROLLBACK; 
DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM); 
END Discount; 
/ 
-- Goi thu tuc: 
BEGIN Discount; END; 
/ 


CREATE OR REPLACE FUNCTION Total_cost_for_student 
(p_student_id IN student.studentid%TYPE) 
RETURN NUMBER 
  IS 
v_total NUMBER; 
v_check NUMBER; 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Kiem tra sinh vien co ton tai khong 
SELECT COUNT(*) INTO v_check 
FROM student WHERE studentid = p_student_id; 
IF v_check = 0 THEN 
RETURN NULL; -- Sinh vien khong ton tai 
END IF; 
-- Tinh tong chi phi: sum(cost cua tung mon da dang ky) 
SELECT NVL(SUM(co.cost), 0) 
INTO v_total 
FROM enrollment e 
JOIN class cl ON e.classid = cl.classid 
JOIN course co ON cl.courseno = co.courseno 
WHERE e.studentid = p_student_id; 
RETURN v_total; 
EXCEPTION 
WHEN OTHERS THEN 
RETURN NULL; 
END Total_cost_for_student; 
/ 
-- Goi ham de kiem tra: 
SELECT Total_cost_for_student(101) AS "Tong chi phi" FROM DUAL; 
-- Hoac trong PL/SQL: 
BEGIN 
DBMS_OUTPUT.PUT_LINE('Tong chi phi: ' || Total_cost_for_student(101)); END; 
/ 


CREATE OR REPLACE TRIGGER trg_course_audit 
BEFORE INSERT OR UPDATE ON course 
FOR EACH ROW 
BEGIN 
IF INSERTING THEN 
:NEW.created_by := USER; 
:NEW.created_date := SYSDATE; 
END IF; 
-- Luon cap nhat modified (ca khi INSERT lan UPDATE) 
:NEW.modified_by := USER; 
:NEW.modified_date := SYSDATE; 
END trg_course_audit; 
/ 
CREATE OR REPLACE TRIGGER trg_class_audit 
BEFORE INSERT OR UPDATE ON class 
FOR EACH ROW 
BEGIN 
IF INSERTING THEN 
:NEW.created_by := USER; 
:NEW.created_date := SYSDATE; 
END IF; 
:NEW.modified_by := USER; 
:NEW.modified_date := SYSDATE; 
END trg_class_audit; 
 / 
 CREATE OR REPLACE TRIGGER trg_instructor_audit
BEFORE INSERT OR UPDATE ON instructor
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.created_by := USER;
        :NEW.created_date := SYSDATE;
    END IF;

    :NEW.modified_by := USER;
    :NEW.modified_date := SYSDATE;
END;
/

CREATE OR REPLACE TRIGGER trg_grade_audit
BEFORE INSERT OR UPDATE ON grade
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.created_by := USER;
        :NEW.created_date := SYSDATE;
    END IF;

    :NEW.modified_by := USER;
    :NEW.modified_date := SYSDATE;
END;
/

CREATE OR REPLACE TRIGGER trg_student_audit
BEFORE INSERT OR UPDATE ON student
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;

    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/

CREATE OR REPLACE TRIGGER trg_enrollment_audit
BEFORE INSERT OR UPDATE ON enrollment
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;

    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/


CREATE OR REPLACE TRIGGER trg_max_enrollment 
BEFORE INSERT ON enrollment 
FOR EACH ROW 
DECLARE 
v_so_lop NUMBER; 
BEGIN
DBMS_OUTPUT.PUT_LINE('USER: ' || USER);
-- Dem so lop sinh vien nay dang dang ky 
SELECT COUNT(*) 
INTO v_so_lop 
FROM enrollment 
WHERE studentid = :NEW.studentid; 
-- Neu da co 3 lop tro len thi tu choi 
IF v_so_lop >= 3 THEN 
RAISE_APPLICATION_ERROR( 
-20001, 
'Sinh vien ' || :NEW.studentid || 
' da dang ky du 3 lop! Khong the dang ky them.' 
); 
END IF; 
END trg_max_enrollment; 
/ 
-- Kiem tra trigger: 
-- Gia su sinh vien 101 da co 3 lop, thu them lop thu 4: 
INSERT INTO enrollment (studentid, classid, enrolldate, createdby, createddate, modifiedby, modifieddate) 
VALUES (101, 999, SYSDATE, USER, SYSDATE, USER, SYSDATE); 
-- -> Oracle se bao loi ORA-20001


-- so sánh truy v?n bth và store
SELECT USER AS username,
       SUM(co.cost) AS tong_tien
FROM enrollment e
JOIN class cl ON e.classid = cl.classid
JOIN course co ON cl.courseno = co.courseno
WHERE e.studentid = 101
GROUP BY USER;

SELECT USER AS username,
       Total_cost_for_student(101) AS tong_tien
FROM dual;


SELECT USER, firstname, lastname
FROM student
WHERE studentid = 101;

SET SERVEROUTPUT ON;

DECLARE
    v_first student.firstname%TYPE;
    v_last  student.lastname%TYPE;
BEGIN
    find_sname(101, v_first, v_last);
    DBMS_OUTPUT.PUT_LINE('Ten: ' || v_first || ' ' || v_last);
END;
/


SELECT USER,
       CASE 
           WHEN finalgrade >= 90 THEN 'A'
           WHEN finalgrade >= 80 THEN 'B'
           ELSE 'C'
       END AS grade
FROM enrollment
WHERE studentid = 101 AND classid = 1;

SET SERVEROUTPUT ON;

DECLARE
    v_score NUMBER;
    v_grade VARCHAR2(2);
BEGIN
    DBMS_OUTPUT.PUT_LINE('USER: ' || USER);

    SELECT finalgrade INTO v_score
    FROM enrollment
    WHERE studentid = 101 AND classid = 1;

    IF v_score >= 90 THEN
        v_grade := 'A';
    ELSIF v_score >= 80 THEN
        v_grade := 'B';
    ELSE
        v_grade := 'C';
    END IF;

    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
END;
/



SELECT USER, courseno, description
FROM course;

SET SERVEROUTPUT ON;

DECLARE
    CURSOR c IS SELECT courseno, description FROM course;
    v_cno NUMBER;
    v_desc VARCHAR2(100);
BEGIN
    DBMS_OUTPUT.PUT_LINE('USER: ' || USER);

    OPEN c;
    LOOP
        FETCH c INTO v_cno, v_desc;
        EXIT WHEN c%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(v_cno || ' - ' || v_desc);
    END LOOP;
    CLOSE c;
END;
/

SELECT USER, firstname
FROM student
WHERE studentid = 999;


SET SERVEROUTPUT ON;

DECLARE
    v_name VARCHAR2(50);
BEGIN
    DBMS_OUTPUT.PUT_LINE('USER: ' || USER);

    SELECT firstname INTO v_name
    FROM student
    WHERE studentid = 999;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Khong tim thay!');
END;
/



CREATE OR REPLACE VIEW vw_course_summary AS 
SELECT co.courseno, 
 co.description, 
 co.cost, 
 COUNT(DISTINCT cl.classid) AS so_lop, 
 COUNT(e.studentid) AS tong_sv
FROM course co 
 LEFT JOIN class cl ON co.courseno = cl.courseno 
 LEFT JOIN enrollment e ON cl.classid = e.classid 
GROUP BY co.courseno, co.description, co.cost 
ORDER BY tong_sv DESC;

SELECT * FROM vw_course_summary; 

CREATE OR REPLACE VIEW vw_student_status AS 
SELECT s.studentid, 
 s.firstname || ' ' || s.lastname AS ho_ten, 
 COUNT(e.classid) AS so_lop_hoc, 
 NVL(SUM(co.cost), 0) AS tong_hoc_phi, 
 ROUND(AVG(e.finalgrade), 2) AS diem_tb 
FROM student s 
 JOIN enrollment e ON s.studentid = e.studentid 
 JOIN class cl ON e.classid = cl.classid 
 JOIN course co ON cl.courseno = co.courseno 
GROUP BY s.studentid, s.firstname, s.lastname 
HAVING COUNT(e.classid) >= 1 
ORDER BY s.studentid; 

SELECT * FROM vw_student_status;

CREATE OR REPLACE VIEW vw_class_availability AS 
SELECT cl.classid, 
 cl.courseno, 
 co.description, 
 i.firstname || ' ' || i.lastname AS ten_giao_vien, 
 cl.capacity, 
 COUNT(e.studentid) AS so_da_dk, 
 cl.capacity - COUNT(e.studentid) AS cho_trong, 
 CASE 
 WHEN cl.capacity - COUNT(e.studentid) > 0 THEN 'Con cho'  ELSE 'Het cho' 
 END AS trang_thai 
FROM class cl 
 JOIN course co ON cl.courseno = co.courseno 
 JOIN instructor i ON cl.instructorid = i.instructorid 
 LEFT JOIN enrollment e ON cl.classid = e.classid 
GROUP BY cl.classid, cl.courseno, co.description, 
 i.firstname, i.lastname, cl.capacity 
HAVING cl.capacity - COUNT(e.studentid) > 0 
ORDER BY cl.classid;

SELECT * FROM vw_class_availability;


CREATE OR REPLACE VIEW vw_top_courses AS 
SELECT courseno, description, cost, tong_dk, hang 
FROM ( 
 SELECT co.courseno, 
 co.description, 
 co.cost, 
 COUNT(e.studentid) AS tong_dk, 
 RANK() OVER (ORDER BY COUNT(e.studentid) DESC) AS hang  FROM course co 
 LEFT JOIN class cl ON co.courseno = cl.courseno 
 LEFT JOIN enrollment e ON cl.classid = e.classid 
 GROUP BY co.courseno, co.description, co.cost 
) 
WHERE hang <= 5 
ORDER BY hang 
WITH READ ONLY; 
SELECT * FROM vw_top_courses; 
-- Thu INSERT vao view nay (se bao loi ORA-42399): 
INSERT INTO vw_top_courses (courseno, description, cost) 
VALUES (999, 'Test', 100); 

CREATE OR REPLACE VIEW vw_pending_enrollment AS 
SELECT studentid, classid, enrolldate, finalgrade, 
 createdby, createddate, modifiedby, modifieddate 
FROM enrollment 
WHERE finalgrade IS NULL 
WITH CHECK OPTION; 

SELECT * FROM vw_pending_enrollment; 

INSERT INTO vw_pending_enrollment 
 (studentid, classid, enrolldate, createdby, createddate, 
 modifiedby, modifieddate) 
VALUES (999, 1, SYSDATE, USER, SYSDATE, USER, SYSDATE);

INSERT INTO vw_pending_enrollment 
 (studentid, classid, enrolldate, finalgrade, 
 createdby, createddate, modifiedby, modifieddate) 
VALUES (998, 1, SYSDATE, 85, USER, SYSDATE, USER, SYSDATE);

CREATE OR REPLACE PROCEDURE enroll_student 
 (p_studentid IN NUMBER, 
 p_classid IN NUMBER) 
IS 
 v_check NUMBER; 
 v_capacity NUMBER; 
 v_enrolled NUMBER; 
BEGIN 
 -- DK1: Sinh vien phai ton tai 
 SELECT COUNT(*) INTO v_check FROM student WHERE studentid =  p_studentid; 
 IF v_check = 0 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien ' || p_studentid || ' khong  ton tai!'); 
 RETURN; 
 END IF; 
 -- DK2: Lop hoc phai ton tai 
 SELECT COUNT(*) INTO v_check FROM class WHERE classid =  p_classid; 
 IF v_check = 0 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Lop hoc ' || p_classid || ' khong ton  tai!'); 
 RETURN; 
 END IF;
 -- DK3: Kiem tra con cho trong 
 SELECT capacity INTO v_capacity FROM class WHERE classid =  p_classid; 
 SELECT COUNT(*) INTO v_enrolled FROM enrollment WHERE classid =  p_classid; 
 IF v_enrolled >= v_capacity THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Lop ' || p_classid || ' da day! ('  || v_enrolled || '/' || v_capacity || ')'); 
 RETURN; 
 END IF; 
 -- DK4: Sinh vien chua dang ky lop nay 
 SELECT COUNT(*) INTO v_check FROM enrollment 
 WHERE studentid = p_studentid AND classid = p_classid;  IF v_check > 0 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien da dang ky lop nay roi!');  RETURN; 
 END IF; 
 -- DK5: Sinh vien chua qua 3 lop 
 SELECT COUNT(*) INTO v_check FROM enrollment WHERE studentid =  p_studentid; 
 IF v_check >= 3 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien da dang ky du 3 lop!');  RETURN; 
 END IF; 
 -- Tat ca OK: INSERT 
 INSERT INTO enrollment 
 (studentid, classid, enrolldate, createdby, createddate, 
 modifiedby, modifieddate)
  VALUES 
 (p_studentid, p_classid, SYSDATE, USER, SYSDATE, USER,  SYSDATE); 
 COMMIT; 
 DBMS_OUTPUT.PUT_LINE('[OK] Dang ky thanh cong! SV ' || p_studentid  || ' -> Lop ' || p_classid); 
EXCEPTION 
 WHEN OTHERS THEN 
 ROLLBACK; 
 DBMS_OUTPUT.PUT_LINE('[LOI HE THONG] ' || SQLERRM); END enroll_student; 
/ 
-- Kiem tra: 
BEGIN 
 enroll_student(101, 5); -- Hop le 
 enroll_student(999, 5); -- SV khong ton tai 
 enroll_student(101, 999); -- Lop khong ton tai 
END; 
/

CREATE OR REPLACE PROCEDURE update_final_grade 
(
    p_studentid IN NUMBER, 
    p_classid   IN NUMBER, 
    p_grade     IN NUMBER
) 
IS 
    v_check NUMBER; 
    v_old_grade NUMBER; 
BEGIN 
    -- Kiem tra diem hop le 
    IF p_grade < 0 OR p_grade > 100 THEN 
        DBMS_OUTPUT.PUT_LINE('[LOI] Diem khong hop le! Phai tu 0 den 100.'); 
        RETURN; 
    END IF; 

    -- Kiem tra ton tai
    SELECT COUNT(*) 
    INTO v_check 
    FROM enrollment 
    WHERE studentid = p_studentid 
      AND classid = p_classid; 

    IF v_check = 0 THEN 
        DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien chua dang ky lop nay!');  
        RETURN; 
    END IF; 

    -- Lay diem cu
    SELECT finalgrade 
    INTO v_old_grade 
    FROM enrollment 
    WHERE studentid = p_studentid 
      AND classid = p_classid;

    -- Update enrollment
    UPDATE enrollment 
    SET finalgrade = p_grade, 
        modifiedby = USER, 
        modifieddate = SYSDATE 
    WHERE studentid = p_studentid 
      AND classid = p_classid; 

    -- Merge sang grade
    MERGE INTO grade g 
USING (SELECT p_studentid AS sid, p_classid AS cid FROM dual) src  
ON (g.studentid = src.sid AND g.classid = src.cid) 

WHEN MATCHED THEN 
    UPDATE SET 
        g.grade = p_grade, 
        g.modified_by = USER, 
        g.modified_date = SYSDATE 

WHEN NOT MATCHED THEN 
    INSERT (studentid, classid, grade, created_by, created_date, modified_by, modified_date) 
    VALUES (p_studentid, p_classid, p_grade, USER, SYSDATE, USER, SYSDATE);

    COMMIT; 

    DBMS_OUTPUT.PUT_LINE('[OK] Da cap nhat diem SV ' || p_studentid 
        || ' lop ' || p_classid 
        || ': Cu=' || NVL(TO_CHAR(v_old_grade),'NULL') 
        || ' -> Moi=' || p_grade); 

EXCEPTION 
    WHEN OTHERS THEN 
        ROLLBACK; 
        DBMS_OUTPUT.PUT_LINE('[LOI] ' || SQLERRM); 
END update_final_grade;
/

DESC grade;

SET SERVEROUTPUT ON;
SELECT USER FROM dual;

BEGIN
    update_final_grade(101, 1, 85);
END;
/

SELECT USER FROM dual;

BEGIN
    update_final_grade(101, 1, 150);
END;
/
SELECT USER FROM dual;

BEGIN
    update_final_grade(999, 1, 80);
END;
/

SELECT *
FROM enrollment
WHERE studentid = 101 AND classid = 1;

CREATE OR REPLACE PROCEDURE transfer_student 
 (p_studentid IN NUMBER, 
 p_old_classid IN NUMBER, 
 p_new_classid IN NUMBER) 
IS 
 v_check NUMBER; 
 v_capacity NUMBER; 
 v_enrolled NUMBER; 
BEGIN 
 -- DK1: Sinh vien dang hoc o lop cu 
 SELECT COUNT(*) INTO v_check FROM enrollment 
 WHERE studentid = p_studentid AND classid = p_old_classid;  IF v_check = 0 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien khong dang hoc lop ' ||  p_old_classid); 
 RETURN; 
 END IF; 
 -- DK2: Lop moi con cho trong 
 SELECT capacity INTO v_capacity FROM class WHERE classid =  p_new_classid; 
 SELECT COUNT(*) INTO v_enrolled FROM enrollment WHERE classid =  p_new_classid; 
 IF v_enrolled >= v_capacity THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Lop moi ' || p_new_classid || ' da  day!'); 
 RETURN; 
 END IF;
 -- DK3: Sinh vien chua dang ky lop moi 
 SELECT COUNT(*) INTO v_check FROM enrollment  WHERE studentid = p_studentid AND classid = p_new_classid;  IF v_check > 0 THEN 
 DBMS_OUTPUT.PUT_LINE('[LOI] Sinh vien da o trong lop moi roi!');  RETURN; 
 END IF; 
 -- Tat ca OK: thuc hien chuyen lop 
 SAVEPOINT sp_truoc_chuyen; 
 -- Buoc 1: Xoa khoi lop cu 
 DELETE FROM enrollment 
 WHERE studentid = p_studentid AND classid = p_old_classid;  SAVEPOINT sp_sau_xoa; 
 -- Buoc 2: Them vao lop moi 
 INSERT INTO enrollment 
 (studentid, classid, enrolldate, createdby, createddate,  modifiedby, modifieddate) 
 VALUES 
 (p_studentid, p_new_classid, SYSDATE, USER, SYSDATE, USER,  SYSDATE); 
 COMMIT; 
 DBMS_OUTPUT.PUT_LINE('[OK] Da chuyen SV ' || p_studentid  || ' tu lop ' || p_old_classid 
 || ' sang lop ' || p_new_classid); 
EXCEPTION

 WHEN OTHERS THEN 
 ROLLBACK TO sp_truoc_chuyen; 
 DBMS_OUTPUT.PUT_LINE('[LOI] Chuyen lop that bai: ' || SQLERRM);  DBMS_OUTPUT.PUT_LINE('Da rollback ve trang thai ban dau.'); END transfer_student; 
/ 

SET SERVEROUTPUT ON;
SELECT * FROM enrollment;
SELECT classid, capacity FROM class;

SELECT USER FROM dual;
BEGIN
    transfer_student(101, 1, 4);
END;
/

SELECT USER FROM dual;
BEGIN
    transfer_student(999, 1, 2);
END;
/

SELECT USER FROM dual;
BEGIN
    transfer_student(101, 2, 3);
END;
/

SELECT USER FROM dual;
BEGIN
    transfer_student(101, 4, 1);
END;
/

CREATE OR REPLACE PROCEDURE report_class_detail 
 (p_classid IN NUMBER) 
IS 
 v_check NUMBER; 
 v_course VARCHAR2(50); 
 v_courseno NUMBER; 
 v_gv VARCHAR2(50); 
 v_loc VARCHAR2(50); 
 v_cap NUMBER; 
 v_stt NUMBER := 0; 
 v_tong NUMBER := 0; 
 v_sum_d NUMBER := 0; 
 v_co_d NUMBER := 0; 
 v_grade_txt VARCHAR2(15); 
BEGIN 
 -- Kiem tra lop ton tai 
 SELECT COUNT(*) INTO v_check FROM class WHERE classid =  p_classid; 
 IF v_check = 0 THEN 
 DBMS_OUTPUT.PUT_LINE('Lop hoc ' || p_classid || ' khong ton tai!');
 RETURN; 
 END IF; 
 -- Lay thong tin lop 
 SELECT co.description, co.courseno, 
 i.firstname || ' ' || i.lastname, 
 cl.location, cl.capacity 
 INTO v_course, v_courseno, v_gv, v_loc, v_cap 
 FROM class cl 
 JOIN course co ON cl.courseno = co.courseno 
 JOIN instructor i ON cl.instructorid = i.instructorid  WHERE cl.classid = p_classid; 
 -- In header bao cao 
 DBMS_OUTPUT.PUT_LINE('=== BAO CAO LOP HOC: ' || p_classid || '  ==='); 
 DBMS_OUTPUT.PUT_LINE('Mon hoc : ' || v_courseno || ' - ' || v_course);  DBMS_OUTPUT.PUT_LINE('Giao vien: ' || v_gv); 
 DBMS_OUTPUT.PUT_LINE('Phong hoc: ' || NVL(v_loc, 'Chua xep  phong')); 
 DBMS_OUTPUT.PUT_LINE('Suc chua : ' || v_cap || ' cho');  DBMS_OUTPUT.PUT_LINE(RPAD('-',50,'-')); 
 DBMS_OUTPUT.PUT_LINE('DANH SACH SINH VIEN:');  DBMS_OUTPUT.PUT_LINE(RPAD('STT',4) || ' | ' || RPAD('Ho Ten',20)  || ' | ' || LPAD('Diem TK',8) || ' | Xep loai'); 
 DBMS_OUTPUT.PUT_LINE(RPAD('-',50,'-')); 
 -- Duyet danh sach sinh vien 
 FOR rec IN ( 
 SELECT s.firstname || ' ' || s.lastname AS ho_ten, 
 e.finalgrade 
 FROM enrollment e 
 JOIN student s ON e.studentid = s.studentid  WHERE e.classid = p_classid 
 ORDER BY s.lastname, s.firstname 
 ) LOOP 
 v_stt := v_stt + 1; 
 v_tong := v_tong + 1; 
 -- Xep loai 
 IF rec.finalgrade IS NULL THEN 
 v_grade_txt := 'Chua co diem'; 
 ELSIF rec.finalgrade >= 90 THEN 
 v_grade_txt := 'A'; 
 v_sum_d := v_sum_d + rec.finalgrade; v_co_d := v_co_d + 1;  ELSIF rec.finalgrade >= 80 THEN 
 v_grade_txt := 'B'; 
 v_sum_d := v_sum_d + rec.finalgrade; v_co_d := v_co_d + 1;  ELSIF rec.finalgrade >= 70 THEN 
 v_grade_txt := 'C'; 
 v_sum_d := v_sum_d + rec.finalgrade; v_co_d := v_co_d + 1;  ELSIF rec.finalgrade >= 50 THEN 
 v_grade_txt := 'D'; 
 v_sum_d := v_sum_d + rec.finalgrade; v_co_d := v_co_d + 1;  ELSE 
 v_grade_txt := 'F'; 
 v_sum_d := v_sum_d + rec.finalgrade; v_co_d := v_co_d + 1;  END IF; 
 DBMS_OUTPUT.PUT_LINE( 
 LPAD(v_stt, 3) || ' | '
 || RPAD(rec.ho_ten, 20) || ' | ' 
 || LPAD(NVL(TO_CHAR(rec.finalgrade),'NULL'), 7) || ' | '  || v_grade_txt 
 ); 
 END LOOP; 
 -- In footer bao cao 
 DBMS_OUTPUT.PUT_LINE(RPAD('-',50,'-')); 
 DBMS_OUTPUT.PUT_LINE('Tong so sinh vien : ' || v_tong); 
 IF v_co_d > 0 THEN 
 DBMS_OUTPUT.PUT_LINE('Diem trung binh lop: ' 
 || ROUND(v_sum_d / v_co_d, 2)); 
 ELSE 
 DBMS_OUTPUT.PUT_LINE('Diem trung binh lop: Chua co diem');  END IF; 
END report_class_detail; 
/ 
-- Goi thu tuc: 
BEGIN 
 report_class_detail(1); 
END; 
/

ALTER TABLE class ADD location VARCHAR2(50);
UPDATE class
SET location = 'Phong A1';
 
CREATE OR REPLACE PROCEDURE sync_grade_from_enrollment IS 
    v_check NUMBER; 
    v_dem_insert NUMBER := 0; 
    v_dem_update NUMBER := 0; 
BEGIN 
    FOR rec IN ( 
        SELECT studentid, classid, finalgrade 
        FROM enrollment 
        WHERE finalgrade IS NOT NULL 
    ) LOOP 

        -- Kiem tra trong GRADE da co chua 
        SELECT COUNT(*) 
        INTO v_check 
        FROM grade 
        WHERE studentid = rec.studentid 
          AND classid = rec.classid; 

        IF v_check = 0 THEN 
            -- INSERT moi 
            INSERT INTO grade 
            (studentid, classid, grade, created_by, created_date, modified_by, modified_date) 
            VALUES 
            (rec.studentid, rec.classid, rec.finalgrade, USER, SYSDATE, USER, SYSDATE); 

            v_dem_insert := v_dem_insert + 1; 

        ELSE 
            -- UPDATE 
            UPDATE grade
            SET grade = rec.finalgrade, 
                modified_by = USER, 
                modified_date = SYSDATE 
            WHERE studentid = rec.studentid 
              AND classid = rec.classid; 

            v_dem_update := v_dem_update + 1; 
        END IF; 

    END LOOP; 

    COMMIT; 

    DBMS_OUTPUT.PUT_LINE('[OK] Dong bo hoan tat!'); 
    DBMS_OUTPUT.PUT_LINE(' So ban ghi INSERT moi : ' || v_dem_insert); 
    DBMS_OUTPUT.PUT_LINE(' So ban ghi UPDATE : ' || v_dem_update); 

EXCEPTION 
    WHEN OTHERS THEN 
        ROLLBACK; 
        DBMS_OUTPUT.PUT_LINE('[LOI] ' || SQLERRM); 
END sync_grade_from_enrollment;
/
BEGIN sync_grade_from_enrollment; 
END; 
/

 
CREATE OR REPLACE TRIGGER trg_check_capacity 
 BEFORE INSERT ON enrollment 
 FOR EACH ROW 
DECLARE 
 v_capacity NUMBER; 
 v_enrolled NUMBER; 
BEGIN 
 -- Lay suc chua lop hoc 
 SELECT capacity INTO v_capacity 
 FROM class WHERE classid = :NEW.classid; 
 -- Dem so SV hien da dang ky 
 SELECT COUNT(*) INTO v_enrolled 
 FROM enrollment WHERE classid = :NEW.classid; 
 -- Tu choi neu lop da day 
 IF v_enrolled >= v_capacity THEN 
 RAISE_APPLICATION_ERROR( 
 -20010, 
 'LOI: Lop ' || :NEW.classid || ' da day! (' 
 || v_enrolled || '/' || v_capacity || ' cho)' 
 ); 
 END IF; 
END trg_check_capacity; 
/
-- Kiem tra trigger (dang ky vao lop da day): 
INSERT INTO enrollment 
 (studentid, classid, enrolldate, createdby, createddate, 
 modifiedby, modifieddate) 
VALUES (999, 1, SYSDATE, USER, SYSDATE, USER, SYSDATE); 


CREATE TABLE grade_audit_log ( 
 log_id NUMBER GENERATED ALWAYS AS IDENTITY,  studentid NUMBER(8), 
 classid NUMBER(8), 
 grade_cu NUMBER(3), 
 grade_moi NUMBER(3), 
 nguoi_sua VARCHAR2(30), 
 thoi_gian DATE 
); 
/ 
CREATE OR REPLACE TRIGGER trg_grade_audit_log 
 AFTER UPDATE OF finalgrade ON enrollment 
 FOR EACH ROW 
BEGIN 
 -- Chi ghi log khi diem THUC SU thay doi 
 IF (:OLD.finalgrade IS NULL AND :NEW.finalgrade IS NOT NULL)  OR (:OLD.finalgrade IS NOT NULL AND :NEW.finalgrade IS NULL)
 OR (:OLD.finalgrade != :NEW.finalgrade) 
 THEN 
 INSERT INTO grade_audit_log 
 (studentid, classid, grade_cu, grade_moi, nguoi_sua, thoi_gian)  VALUES 
 (:OLD.studentid, :OLD.classid, :OLD.finalgrade, 
 :NEW.finalgrade, USER, SYSDATE); 
 END IF; 
END trg_grade_audit_log; 
/

UPDATE enrollment 
SET finalgrade = 90
WHERE studentid = 101 AND classid = 2;
SELECT * FROM grade_audit_log; 

CREATE OR REPLACE TRIGGER trg_prevent_course_delete 
BEFORE DELETE ON course 
FOR EACH ROW 
DECLARE 
    v_so_lop NUMBER; 
BEGIN
    SELECT COUNT(*) 
    INTO v_so_lop 
    FROM class 
    WHERE courseno = :OLD.courseno; 

    IF v_so_lop > 0 THEN 
        RAISE_APPLICATION_ERROR( 
            -20020, 
            'Khong the xoa mon hoc ' || :OLD.courseno || 
            ' (' || :OLD.description || ') ' || 
            'vi con ' || v_so_lop || ' lop hoc dang ton tai!' 
        ); 
    END IF; 

    -- Neu v_so_lop = 0: cho phep xoa

END trg_prevent_course_delete;
/
DELETE FROM course WHERE courseno = 10; 
DELETE FROM course WHERE courseno = 999; -- Mon khong co lop nao ROLLBACK; 

CREATE TABLE class_grade_summary ( 
 classid NUMBER(8) PRIMARY KEY, 
 so_sv NUMBER, 
 diem_tb NUMBER(5,2),
 diem_cao_nhat NUMBER(3), 
 diem_thap_nhat NUMBER(3), 
 cap_nhat_luc DATE 
); 
/ 
CREATE OR REPLACE TRIGGER trg_update_grade_summary  
AFTER INSERT OR UPDATE OR DELETE ON enrollment  
DECLARE 
    v_classid NUMBER; 
    v_so_sv NUMBER; 
    v_diem_tb NUMBER; 
    v_max_d NUMBER; 
    v_min_d NUMBER; 
BEGIN 
    -- c?p nh?t toàn b? các l?p (??n gi?n hóa)
    FOR rec IN (SELECT DISTINCT classid FROM enrollment) LOOP

        SELECT COUNT(finalgrade), 
               ROUND(AVG(finalgrade), 2), 
               MAX(finalgrade), 
               MIN(finalgrade) 
        INTO v_so_sv, v_diem_tb, v_max_d, v_min_d  
        FROM enrollment
        WHERE classid = rec.classid 
          AND finalgrade IS NOT NULL; 

        MERGE INTO class_grade_summary cgs 
        USING (SELECT rec.classid AS cid FROM dual) src 
        ON (cgs.classid = src.cid) 

        WHEN MATCHED THEN 
            UPDATE SET 
                so_sv = v_so_sv, 
                diem_tb = v_diem_tb, 
                diem_cao_nhat = v_max_d, 
                diem_thap_nhat = v_min_d, 
                cap_nhat_luc = SYSDATE 

        WHEN NOT MATCHED THEN 
            INSERT (classid, so_sv, diem_tb, diem_cao_nhat, diem_thap_nhat, cap_nhat_luc) 
            VALUES (rec.classid, v_so_sv, v_diem_tb, v_max_d, v_min_d, SYSDATE); 

    END LOOP;

END;
/

UPDATE enrollment SET finalgrade = 90 WHERE studentid=101 AND  classid=1; 
COMMIT; 
SELECT * FROM class_grade_summary WHERE classid = 1; 



CREATE OR REPLACE VIEW vw_instructor_workload AS 
SELECT i.instructorid, 
       i.firstname || ' ' || i.lastname AS ho_ten, 

       COUNT(DISTINCT cl.classid) AS so_lop, 
       COUNT(e.studentid) AS tong_sv, 

       ROUND(AVG(e.finalgrade), 2) AS diem_tb_chung,  

       CASE 
           WHEN COUNT(DISTINCT cl.classid) >= 3 THEN 'Ban nhieu'  
           WHEN COUNT(DISTINCT cl.classid) = 2 THEN 'Binh thuong'  
           ELSE 'Nhe nhang' 
       END AS muc_ban 

FROM instructor i 
LEFT JOIN class cl 
    ON i.instructorid = cl.instructorid 
LEFT JOIN enrollment e 
    ON cl.classid = e.classid 

GROUP BY i.instructorid, i.firstname, i.lastname 

ORDER BY so_lop DESC;
/
SELECT * FROM vw_instructor_workload;
--B??c 2: Th? t?c print_system_report: 
CREATE OR REPLACE PROCEDURE print_system_report 
IS 
    v_so_mon NUMBER; 
    v_so_lop NUMBER; 
    v_so_sv NUMBER; 
    v_so_gv NUMBER; 
BEGIN 
    -- Lay so lieu tong the 
    SELECT COUNT(*) INTO v_so_mon FROM course; 
    SELECT COUNT(*) INTO v_so_lop FROM class; 
    SELECT COUNT(*) INTO v_so_sv FROM student; 
    SELECT COUNT(*) INTO v_so_gv FROM instructor; 

    -- In header 
    DBMS_OUTPUT.PUT_LINE('=============================================='); 
    DBMS_OUTPUT.PUT_LINE(' BAO CAO TOAN HE THONG QUAN LY KHOA HOC'); 
    DBMS_OUTPUT.PUT_LINE('=============================================='); 

    DBMS_OUTPUT.PUT_LINE('Tong so mon hoc : ' || v_so_mon); 
    DBMS_OUTPUT.PUT_LINE('Tong so lop hoc : ' || v_so_lop); 
    DBMS_OUTPUT.PUT_LINE('Tong so sinh vien: ' || v_so_sv); 
    DBMS_OUTPUT.PUT_LINE('Tong so giao vien: ' || v_so_gv); 
    DBMS_OUTPUT.PUT_LINE(RPAD('-',50,'-')); 

    -- Phan 1: Thong ke giao vien
    DBMS_OUTPUT.PUT_LINE('THONG KE GIAO VIEN:'); 

    FOR rec IN (SELECT * FROM vw_instructor_workload) LOOP 
        DBMS_OUTPUT.PUT_LINE( 
            ' ' || RPAD(rec.ho_ten, 25) 
            || ' | ' || LPAD(rec.so_lop, 2) || ' lop' 
            || ' | ' || LPAD(rec.tong_sv, 3) || ' SV' 
            || ' | DTB: ' || NVL(TO_CHAR(rec.diem_tb_chung),'--')
            || ' | ' || rec.muc_ban 
        ); 
    END LOOP; 

    DBMS_OUTPUT.PUT_LINE(RPAD('-',50,'-')); 

    -- Phan 2: Top 3 mon hoc
    DBMS_OUTPUT.PUT_LINE('TOP 3 MON HOC DUOC DANG KY NHIEU NHAT:'); 

    FOR rec IN (SELECT * FROM vw_top_courses WHERE hang <= 3) LOOP 
        DBMS_OUTPUT.PUT_LINE( 
            ' ' || rec.hang || '. ' 
            || RPAD(rec.description, 30) 
            || ' - ' || rec.tong_dk || ' luot dang ky' 
        ); 
    END LOOP; 

    DBMS_OUTPUT.PUT_LINE('=============================================='); 

END print_system_report;
/
-- Chay bao cao: 
SET SERVEROUTPUT ON SIZE 1000000; 
BEGIN print_system_report; END; 
/