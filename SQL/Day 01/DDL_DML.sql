
DROP TABLE students;


-- DDL  :: CREATE , ALTER , DROP, TRUNCATE
CREATE TABLE students (
	RollNumber NUMERIC,
	Name VARCHAR(45),
	Address CHAR(45)
);

-- students 2
CREATE TABLE students2 as SELECT * FROM students; 
DROP TABLE students2;
SELECT * FROM students2;



-- STUDENTS 3
CREATE TABLE students3 AS SELECT * FROM students where 'FALSE';
SELECT * FROM students3;


-- STUDENTS 4
CREATE TABLE students4 AS SELECT * FROM students where 'TRUE';
SELECT * FROM students4;

-- STUDENTS 5
CREATE TABLE students5 AS SELECT RollNUmber, Name FROM students;
SELECT * FROM students5;
TRUNCATE students5;

ALTER TABLE students5 ADD COLUMN contact VARCHAR(10);



-- DML & DQL
INSERT INTO students (RollNumber, Name, Address)
VALUES
(101, 'Rahul Sharma', 'Lucknow'),
(102, 'Amit Verma', 'Delhi'),
(103, 'Priya Singh', 'Pune'),
(104, 'Neha Gupta', 'Mumbai'),
(105, 'Rohit Kumar', 'Jaipur');

SELECT * FROM students;
ALTER TABLE students DROP COLUMN contact;

DELETE from students where 'true';



