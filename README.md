Task 1: Database Setup and Schema Design

# What I Did:
- Removed old tables/sequences (if any).
- Created 4 tables: Department, Student, Course, Enrollment.
- Added sequences + triggers so IDs get generated automatically.
- Inserted some sample data and checked it with SELECT queries.
- Made an ER diagram to show how tables are connected.

# Tables in My Database:
1. "Department" → stores department information.  
2. "Student"    → student details (linked to Department).  
3. "Course"     → course details (linked to Department).
4. "Enrollment" → connects Students and Courses (many-to-many relationship).  

# Interview Questions:

1. What is normalization?  
Normalization is the process of organizing a database so that data is not repeated unnecessarily and everything is stored logically.  
Example: Keeping student info and department information in separate tables instead of one big table.

2. What is the difference between Primary Key and Foreign Key?  
- Primary Key: A unique identifier for each record in a table no duplicates and no NULLs.  
- Foreign Key: A column that links one table to another by referencing the primary key of that table.

3. What are constraints?
Constraints are rules applied to table columns to make the data stay correct.  
Common examples:  
- PRIMARY KEY, FOREIGN KEY  
- NOT NULL, UNIQUE  
- CHECK

4. What is a surrogate key?  
A surrogate key is an automatically created unique ID for a record, instead of using a real-world attribute.  
Example: Using 'student_id' instead of a student’s name.

5. How do you avoid data redundancy?  
- By "normalizing" the tables.  
- Using primary and foreign keys properly.  
- Designing the database thoughtfully to avoid repeating the same data in multiple places.

6. What is an ER diagram?
An ER (Entity-Relationship) diagram is a visual representation of the database tables, their columns, and how they are connected.

7. What are the types of relationships in DBMS?  
- One-to-One (1:1): One entity relates to one other entity (e.g, one person has one passport).  
- One-to-Many (1:M): One entity relates to many others (e.g, one department has many students).  
- Many-to-Many (M:M): Many entities relate to many others (e.g, students enroll in many courses, and courses have many students).

8. What is the purpose of AUTO_INCREMENT?
AUTO_INCREMENT automatically generates unique IDs for a column, so you don’t have to type them manually.  
(In Oracle, we do the same using sequences and triggers.)

9. What is the default storage engine in MySQL?  
"InnoDB" — it supports transactions, foreign keys, etc.

10. What is a composite key?  
A composite key is a primary key made from two or more columns together.  
Example: In the 'Enrollment' table, '(student_id, course_id)' is a composite key.

## ER diagram is available here: ![ER Diagram](ER_Diagram.png)

##  How to Run
1. Run `schema.sql` → creates tables, sequences, triggers.  
2. Run `inserts.sql` → adds sample data.  
3. Use `SELECT * FROM table_name;` to check results.  

