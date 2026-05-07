CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(255)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(12,2),
    payment_date DATE
);

INSERT INTO Students VALUES
(1, 'Nguyen Van A', 'a@gmail.com'),
(2, 'Tran Thi B', 'b@gmail.com'),
(3, 'Le Van C', 'c@gmail.com'),
(4, 'Pham Thi D', 'd@gmail.com'),
(5, 'Hoang Van E', 'e@gmail.com');

INSERT INTO Payments VALUES
(1, 1, 3000000, '2024-01-10'),
(2, 1, 2000000, '2024-05-12'),
(3, 3, 1500000, '2024-03-20'),
(4, 5, 500000, '2023-12-15');

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);