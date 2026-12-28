CREATE TABLE EnrollmentLab (
 student_id INT,
 course_id INT,
 enrolled_date DATE NOT NULL,
 PRIMARY KEY (student_id,course_id)
) ENGINE=InnoDB;
INSERT INTO EnrollmentLab VALUES
(1,101,'2026-01-10'),(1,102,'2026-01-10'),
(2,101,'2026-01-11');
INSERT INTO EnrollmentLab VALUES (1,101,'2026-02-01');

CREATE TABLE BookingLab (
 booking_id INT AUTO_INCREMENT PRIMARY KEY,
 room_no INT NOT NULL,
 booking_date DATE NOT NULL,
 UNIQUE KEY uq_bl_room_date (room_no,booking_date)
) ENGINE=InnoDB;
INSERT INTO BookingLab(room_no,booking_date)
VALUES (101,'2026-01-10'),(101,'2026-01-11');