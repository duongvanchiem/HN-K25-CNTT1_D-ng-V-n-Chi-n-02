CREATE DATABASE hackathon_sql;
USE hackathon_sql;

CREATE TABLE Members(
member_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15) NOT NULL,
membership_type VARCHAR(50) DEFAULT 'Unknown',
join_date DATE
);

CREATE TABLE Trainers(
trainer_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
specialty VARCHAR(100),
experience INT,
salary DECIMAL(12,2)
);

CREATE TABLE  Classes(
class_id VARCHAR(5) PRIMARY KEY,
class_name VARCHAR(100) UNIQUE,
trainer_id VARCHAR(5)
schedule_time DATETIME,
max_capacity INT,
fee DECIMAL(10,2),
);

CREATE TABLE Enrollments(
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
class_id VARCHAR(5) NOT NULL,
member_id VARCHAR(5),
status VARCHAR(20),
enroll_date DATE
);

INSERT INTO Members (member_id, full_name, email, phone, membership_type, join_date)
VALUES
(M01 Nguyễn Văn An an.nguyen@gmail.com 0912345678 Premium 2025-01-15),
(M02 Trần Thị Bình binh.tran@gmail.com 0987654321 VIP 2025-02-20),
(M03 Lê Hoàng Cường cuong.le@gmail.com 0978123456 Basic 2025-03-10),
(M04 Phạm Minh Dũng dung.pham@gmail.com 0909876543 Premium 2025-04-05),

INSERT INTO Trainers  (trainer_id, full_name, specialty, experience, salary)
VALUES 
(T01 Coach Alex Strength Training 8 25,000,000.00),
(T02 Huấn luyện viên Lan Yoga & Pilates 6 18,000,000.00),
(T03 Coach Minh Functional Fitness 10 30,000,000.00),

INSERT INTO Classes (class_id, class_name, trainer_id, schedule_time, max_capacity, fee)
VALUES
(C01 Morning Strength T01 2025-11-10 06:30:00 20 150,000.00),
(C02 Yoga Flow T02 2025-11-10 17:30:00 15 120,000.00),
(C03 HIIT Burn T03 2025-11-11 18:00:00 18 180,000.00),
(C04 Power Lifting T01 2025-11-12 07:00:00 12 200,000.00),

INSERT INTO Enrollments (enrollment_id, class_id, member_id, status, enroll_date)
VALUES
(1 C01 M01 Confirmed 2025-11-01),
(2 C02 M02 Confirmed 2025-11-02),
(3 C01 M03 Canceled 2025-11-03),
(4 C04 M01 Confirmed 2025-11-05),
(5 C03 M04 Pending 2025-11-06),


UPDATE Enrollments
SET class_id = 'C03'
	fee = fee*20
    
UPDATE Members 
SET membership_type = 'Premium, VIP, Basic',
WHERE member_id = 'VIP Elite'

DELETE FROM Enrollments
WHERE status= 'Cancelled';

SELECT class_id, COUNT(*) AS fee
FROM fee
GROUP BY class_id
HAVING COUNT(*) >=0;

UPDATE  Enrollments
SET class_id = 'Confirmed, Canceled'
WHERE status = 'Pending'

ALTER TABLE Members
ADD COLUMN gender (VARCHAR(10))
ALTER 'Male', 'Female', 'Other';

SELECT *
FROM Classes
WHERE specialty = "Strength" "Fitness";

SELECT * 
FROM Members
WHERE full_name = "n";
		
SELECT*
FROM Classes
ORDER BY schedule_time ASC;

SELECT Classes
FROM fee 
GROUP BY fee DESC;
















