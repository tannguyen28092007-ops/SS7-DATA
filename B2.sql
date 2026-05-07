CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(15,2)
);

INSERT INTO Payments VALUES
(1, 101, 3000000),
(2, 101, 4000000),
(3, 101, 5000000),
(4, 102, 2000000),
(5, 102, 1500000),
(6, 103, 7000000),
(7, 103, 5000000),
(8, 104, 1000000),
(9, 105, 12000000);

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;