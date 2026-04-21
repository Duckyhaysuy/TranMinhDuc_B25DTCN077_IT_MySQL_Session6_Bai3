CREATE DATABASE Hotel_system;
USE Hotel_system;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO Bookings (user_id, status) VALUES
(1,'CANCELLED'),(1,'CANCELLED'),(1,'CANCELLED'),
(1,'CANCELLED'),(1,'CANCELLED'),(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'COMPLETED'),(1,'COMPLETED'),(1,'PENDING'),
(1,'COMPLETED'),(1,'COMPLETED'),

(2,'CANCELLED'),(2,'CANCELLED'),
(2,'COMPLETED'),(2,'COMPLETED'),(2,'COMPLETED'),
(2,'COMPLETED'),(2,'COMPLETED'),
(2,'PENDING'),(2,'PENDING'),(2,'COMPLETED'),

(3,'CANCELLED'),(3,'CANCELLED'),(3,'CANCELLED'),
(3,'CANCELLED'),(3,'CANCELLED'),
(3,'COMPLETED'),

(4,'CANCELLED'),(4,'CANCELLED'),(4,'CANCELLED'),
(4,'CANCELLED'),(4,'CANCELLED'),(4,'CANCELLED'),
(4,'COMPLETED'),(4,'COMPLETED'),(4,'COMPLETED'),
(4,'COMPLETED'),(4,'COMPLETED'),
(4,'PENDING'),(4,'PENDING'),(4,'COMPLETED'),(4,'COMPLETED');

SELECT user_id, COUNT(*) total_booking, SUM( CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) cancelled_count
FROM Bookings
GROUP BY user_id
HAVING total_booking >= 10 AND cancelled_count > 5;

-- Ta nên dùng CASE, WHEN, THEN để dễ dàng hơn cho việc tính các phòng bị hủy 'CANCELLED' THEN 1
-- Dùng SUM để tính chính xác các phòng bị hủy