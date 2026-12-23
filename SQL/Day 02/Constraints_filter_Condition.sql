
CREATE TABLE emp (
 emp_id 	SERIAL 			PRIMARY KEY, -- auto-increment (no AUTO_INCREMENT)
 first_name VARCHAR(50) 	NOT NULL,
 last_name 	VARCHAR(50) 	NOT NULL,
 email 		VARCHAR(100) 	UNIQUE,
 phone 		CHAR(10),
 age 		SMALLINT 		CHECK (age >= 5 AND age <= 100),
 city 		VARCHAR(50) 	DEFAULT 'Unknown', -- single quotes only
 marks 		NUMERIC(5, 2),
 gender 	TEXT 			CHECK (gender IN ('M','F','Other')), -- no ENUM
 is_active 	BOOLEAN 		DEFAULT TRUE, -- no TINYINT(1)
 created_at TIMESTAMPTZ 	DEFAULT NOW() -- timezone-aware
 -- PRIMARY KEY (emp_id)
);

SELECT * FROM EMP WHERE first_name ILIKE 'r%' AND first_name ILIKE '%a';

SELECT * FROM emp WHERE city IN ('Delhi','Kanpur','Pune');
SELECT * FROM emp WHERE city not IN ('Delhi','Kanpur','Pune');

SELECT * FROM emp WHERE city Is NULL;

SELECT * FROM emp WHERE city Is NOT NULL;

SELECT * FROM emp WHERE marks > 80 AND age >=20;
SELECT * FROM emp WHERE marks > 80 or age >=20;


INSERT INTO emp
(first_name, last_name, email, phone, age, city, marks, gender, is_active)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 25, 'Lucknow', 85.50, 'M', TRUE),

('Priya', 'Verma', 'priya@gmail.com', '9876543211', 22, 'Delhi', 92.75, 'F', TRUE),

('Amit', 'Singh', 'amit@gmail.com', '9876543212', 28, 'Pune', 78.25, 'M', TRUE),

('Sneha', 'Patel', 'sneha@gmail.com', '9876543213', 24, 'Mumbai', 88.00, 'F', TRUE),

('Rohit', 'Gupta', 'rohit@gmail.com', '9876543214', 30, 'Lucknow', 65.50, 'M', FALSE),

('Anjali', 'Mishra', 'anjali@gmail.com', '9876543215', 26, 'Kanpur', 95.25, 'F', TRUE),

('Vikas', 'Yadav', 'vikas@gmail.com', '9876543216', 35, 'Delhi', 72.50, 'M', TRUE),

('Neha', 'Joshi', 'neha@gmail.com', '9876543217', 21, 'Pune', 89.75, 'F', TRUE),

('Karan', 'Malhotra', 'karan@gmail.com', '9876543218', 29, 'Jaipur', 55.00, 'M', FALSE),

('Pooja', 'Agarwal', 'pooja@gmail.com', '9876543219', 23, 'Mumbai', 91.50, 'F', TRUE),

('Arjun', 'Mehta', 'arjun@gmail.com', '9876543220', 32, 'Bangalore', 68.75, 'M', TRUE),

('Kavita', 'Rao', 'kavita@gmail.com', '9876543221', 27, 'Chennai', 82.25, 'F', TRUE),

('Suresh', 'Kumar', 'suresh@gmail.com', '9876543222', 40, 'Unknown', 45.50, 'M', FALSE),

('Riya', 'Shah', 'riya@gmail.com', '9876543223', 20, 'Hyderabad', 97.00, 'F', TRUE),

('Manish', 'Tiwari', 'manish@gmail.com', '9876543224', 45, 'Lucknow', 60.25, 'M', TRUE),

('Ayesha', 'Khan', 'ayesha@gmail.com', '9876543225', 31, 'Delhi', 86.50, 'Other', TRUE),

('Deepak', 'Saxena', 'deepak@gmail.com', '9876543226', 19, 'Pune', 74.00, 'M', FALSE),

('Simran', 'Kaur', 'simran@gmail.com', '9876543227', 33, 'Jaipur', 90.25, 'F', TRUE),

('Nikhil', 'Jain', 'nikhil@gmail.com', '9876543228', 38, 'Mumbai', 58.75, 'M', TRUE),

('Isha', 'Chopra', 'isha@gmail.com', '9876543229', 18, 'Bangalore', 93.50, 'F', TRUE);
