CREATE DATABASE Bai_3;
USE Bai_3;

CREATE TABLE Bookings (
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO Bookings VALUES 
(101, 'COMPLETED'), (101, 'CANCELLED'), (101, 'CANCELLED'), 
(101, 'CANCELLED'), (101, 'CANCELLED'), (101, 'CANCELLED'),
(102, 'COMPLETED'), (102, 'COMPLETED');

SELECT user_id, 
       COUNT(*) AS total_bookings,
       SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_count
FROM Bookings
GROUP BY user_id
HAVING total_bookings >= 5 AND cancelled_count > 3;