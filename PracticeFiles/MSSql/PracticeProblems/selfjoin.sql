CREATE TABLE Lesson (
    LessonID INT PRIMARY KEY,
    CourseID INT,
    Title VARCHAR(100),
    SequenceOrder INT,
    DurationMinutes INT
);

INSERT INTO Lesson VALUES
(1, 1, 'Java Basics', 1, 30),
(2, 1, 'OOP Concepts', 2, 45),
(3, 1, 'Collections', 3, 40),
(4, 1, 'Multithreading', 4, 60),

(5, 2, 'SQL Basics', 1, 30),
(6, 2, 'Joins', 2, 45),
(7, 2, 'Subqueries', 3, 50),
(8, 2, 'Indexes', 4, 35),
(9, 2, 'Transactions', 5, 60),

(10, 3, 'Python Basics', 1, 25),
(11, 3, 'Data Structures', 2, 40),
(12, 3, 'File Handling', 3, 30);

SELECT l1.Title as currentCourse, l2.Title as nextCourse
FROM Lesson as l1 left JOIN Lesson as l2
ON l1.CourseID = l2.CourseID
AND l2.SequenceOrder = l1.SequenceOrder + 1
WHERE l1.CourseID = 1;

-- Real world: students from the same country

-- good question: find stus with same country
SELECT a.FirstName, b.FirstName, a.Country
FROM   Student a
JOIN   Student b
       ON  b.Country   = a.Country
       AND b.StudentID > a.StudentID
ORDER  BY a.Country, a.StudentID, b.StudentID;

-- Using Enrollment twice, list pairs of students enrolled in the SAME course (each pair once), with the CourseID.
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT
);
INSERT INTO Enrollment VALUES
(1, 101, 10),
(2, 102, 10),
(3, 103, 10),
(4, 101, 20),
(5, 104, 20),
(6, 105, 30),
(7, 102, 30),
(8, 106, 10),
(9, 107, 20);

SELECT en1.StudentID, en2.StudentID FROM
Enrollment as en1 JOIN Enrollment as en2
ON en1.CourseID = en2.CourseID
AND en1.StudentID > en2.StudentID;