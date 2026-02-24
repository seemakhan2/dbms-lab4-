-- same table & data as the second lab -- 
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    major VARCHAR(50),
    class_year INT
);


CREATE TABLE Courses (
    course_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100),
    credits INT CHECK (credits > 0)
);


CREATE TABLE Enrollments (
    student_id INT,
    course_id VARCHAR(10), 
    term VARCHAR(20),
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id, term),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) 
);
-- data-- 
INSERT INTO Students (student_id, name, major, class_year) VALUES
(1001, 'Seema', 'Computer Science', 2027), 
(1002, 'Sienna', 'Psychology', 2027), 
(1003, 'Matt', 'Education', 2026),
(1004, 'Marina', 'Fashion' ,2025),
(1005, 'Jeffrey', 'Pre Law', 2028),
(1006, 'Jose', 'Mathematics', 2029); 


INSERT INTO Courses (course_id, title, credits) VALUES
('333', 'Discrete Mathematics', 4),
('222', 'Database Management', 4), 
('133', 'English', 3),
('444', 'Psychology', 3),
('CMPT308', 'Database Systems', 4); 


INSERT INTO Enrollments (student_id, course_id, term, grade) VALUES
(1001, '222', '2026SP', NULL),
(1001, '333', '2026SP', 'B'),
(1002, '444', '2026SP', NULL),
(1002, '133', '2025FA', 'A'),
(1003, '133', '2025FA', 'A'),
(1004, '133', '2026SP', 'B'),
(1005, '333', '2025FA', 'C'),
(1006, '333', '2026SP', 'A'),
(1003, '333', '2026SP', NULL),
(1004, '333', '2026SP', NULL);


-- Part A
--INNER JOIN (2 tables): 
SELECT s.name, e.course_id
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.term = '2026SP';

--INNER JOIN (3 tables): 
SELECT s.name, c.title, e.term
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE e.term = '2026SP';

-- LEFT JOIN: 
SELECT c.course_id, c.title, COUNT(e.student_id) enrollments
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id AND e.term = '2026SP'
GROUP BY c.course_id, c.title;

-- Part B
-- 1. Count per group: 
SELECT major, COUNT(*) num_students
FROM Students
GROUP BY major
ORDER BY num_students DESC;

-- 2. Join + GROUP BY:
SELECT c.course_id, c.title, COUNT(e.student_id) num_enrollments
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.term = '2026SP'
GROUP BY c.course_id, c.title;

-- 3. HAVING: 
SELECT course_id, COUNT(student_id) num_enrollments
FROM Enrollments
WHERE term = '2026SP'
GROUP BY course_id
HAVING COUNT(student_id) >= 3;

-- Part C
-- 1. IN subquery
SELECT name
FROM Students
WHERE student_id IN (
    SELECT student_id 
    FROM Enrollments 
    WHERE course_id = '308' AND term = '2026SP'
);

-- 2. EXISTS subquery
SELECT course_id, title
FROM Courses c
WHERE EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.course_id AND e.term = '2026SP'
);

-- 3. Correlated subquery 
SELECT student_id
FROM Enrollments
WHERE term = '2026SP'
GROUP BY student_id
HAVING COUNT(course_id) >= 2;

-- Part D
-- 1. UNION
SELECT student_id, name 
FROM Students 
WHERE major = 'Computer Science'
UNION
SELECT student_id, 
name FROM Students 
WHERE major = 'Data Science';

-- 2. EXCEPT
SELECT student_id, name 
FROM Students 
WHERE major = 'Computer Science'
EXCEPT
SELECT s.student_id, s.name
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.course_id = '308' AND e.term = '2026SP';

-- Part E
--CHATGPT 
SELECT 
    c.course_id,
    c.title,
    COUNT(DISTINCT e.student_id) AS student_count
FROM Courses c
LEFT JOIN Enrollments e
    ON c.course_id = e.course_id
    AND e.term = '2026SP'
GROUP BY 
    c.course_id, 
    c.title
ORDER BY 
    student_count DESC,
    c.course_id;

--GEMINI--
SELECT c.course_id, c.title, COUNT(DISTINCT e.student_id) num_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id AND e.term = '2026SP'
GROUP BY c.course_id, c.title
ORDER BY num_students DESC, c.course_id;



