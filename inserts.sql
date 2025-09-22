-- Insert Sample Data

-- Departments
INSERT INTO Department (name) VALUES ('Computer Science');
INSERT INTO Department (name) VALUES ('Electrical');
INSERT INTO Department (name) VALUES ('Mechanical');

-- Students
INSERT INTO Student (name, department_id) VALUES ('Ashlesh', 1);
INSERT INTO Student (name, department_id) VALUES ('Gagana', 2);

-- Courses
INSERT INTO Course (name, department_id) VALUES ('DBMS', 1);
INSERT INTO Course (name, department_id) VALUES ('Networks', 1);
INSERT INTO Course (name, department_id) VALUES ('Circuits', 2);

-- Enrollments
INSERT INTO Enrollment (student_id, course_id) VALUES (1, 1);
INSERT INTO Enrollment (student_id, course_id) VALUES (1, 2);
INSERT INTO Enrollment (student_id, course_id) VALUES (2, 3);