	CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10,2),
    instructor_id INT
);

INSERT INTO Courses VALUES
(1, 'SQL Basic', 500000, 5),
(2, 'Java Core', 700000, 5),
(3, 'Python AI', 900000, 5),
(4, 'HTML CSS', 500000, 2),
(5, 'ReactJS', 700000, 3),
(6, 'NodeJS', 1200000, 4),
(7, 'Data Analyst', 900000, 6),
(8, 'UI UX Design', 300000, 7);

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);