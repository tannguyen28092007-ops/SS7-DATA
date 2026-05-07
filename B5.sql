CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(12,2)
);

INSERT INTO Courses VALUES
(1, 'SQL Basic', 500000),
(2, 'Java Core', 700000),
(3, 'Python AI', 900000),
(4, 'ReactJS', 1200000),
(5, 'NodeJS', 1500000);

SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Courses
    ) AS Price_Difference
FROM Courses;