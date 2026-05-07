CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10,2)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT
);

INSERT INTO Courses VALUES
(1, 'SQL Basic', 500000),
(2, 'Java Core', 700000),
(3, 'Python AI', 900000),
(4, 'ReactJS', 1200000),
(5, 'NodeJS', 1500000);

INSERT INTO Enrollments VALUES
(1, 101, 1),
(2, 102, 2),
(3, 103, NULL),
(4, 104, 1);

SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.course_id
);	