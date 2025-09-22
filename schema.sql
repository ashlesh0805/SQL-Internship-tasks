BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Enrollment CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Student CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Course CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Department CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_department';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_student';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_course';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Create Tables


CREATE TABLE Department (
    department_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL
);

CREATE TABLE Student (
    student_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    department_id NUMBER,
    CONSTRAINT fk_student_dept FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

CREATE TABLE Course (
    course_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    department_id NUMBER,
    CONSTRAINT fk_course_dept FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

CREATE TABLE Enrollment (
    student_id NUMBER NOT NULL,
    course_id NUMBER NOT NULL,
    enrollment_date DATE DEFAULT SYSDATE,
    CONSTRAINT pk_enrollment PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

--Create Sequences for Auto-PK

CREATE SEQUENCE seq_department START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_student START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_course START WITH 1 INCREMENT BY 1;


-- Create Triggers for Auto-PK

-- Department PK Trigger
CREATE OR REPLACE TRIGGER trg_department_pk
BEFORE INSERT ON Department
FOR EACH ROW
BEGIN
    IF :NEW.department_id IS NULL THEN
        SELECT seq_department.NEXTVAL INTO :NEW.department_id FROM dual;
    END IF;
END;
/

-- Student PK Trigger
CREATE OR REPLACE TRIGGER trg_student_pk
BEFORE INSERT ON Student
FOR EACH ROW
BEGIN
    IF :NEW.student_id IS NULL THEN
        SELECT seq_student.NEXTVAL INTO :NEW.student_id FROM dual;
    END IF;
END;
/

-- Course PK Trigger
CREATE OR REPLACE TRIGGER trg_course_pk
BEFORE INSERT ON Course
FOR EACH ROW
BEGIN
    IF :NEW.course_id IS NULL THEN
        SELECT seq_course.NEXTVAL INTO :NEW.course_id FROM dual;
    END IF;
END;
/


