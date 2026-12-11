-- Q1
-- Create database
CREATE DATABASE fest_registrations_db;

USE hrdb;

CREATE TABLE online_registrations (
reg_id INT PRIMARY KEY,
student_name VARCHAR(50),
college VARCHAR(100),
event_name VARCHAR(50),
fee_inr INT,
reg_date DATE
);

CREATE TABLE counter_registrations (
reg_id INT PRIMARY KEY,
student_name VARCHAR(50),
college VARCHAR(100),
event_name VARCHAR(50),
fee_inr INT,
reg_date DATE
);

INSERT INTO online_registrations
VALUES
(1, 'Aarav Shah', 'Sunrise Arts College', 'Dance', 300, '2026-12-01'),
(2, 'Priya Patel', 'Greenfield College', 'Singing', 200, '2026-12-02'),
(3, 'Rahul Mehta', 'Sunrise Arts College', 'Coding', 500, '2026-12-03'),
(4, 'Neha Joshi', 'Riverdale College', 'Painting', 150, '2026-12-04'),
(5, 'Karan Desai', 'Greenfield College', 'Dance', 300, '2026-12-05'),
(6, 'Riya Shah', 'Sunrise Arts College', 'Photography', 250, '2026-12-06'),
(7, 'Dev Patel', 'Hilltop College', 'Singing', 200, '2026-12-07'),
(8, 'Anaya Mehta', 'Riverdale College', 'Coding', 500, '2026-12-08'),
(9, 'Vivek Shah', 'Greenfield College', 'Drama', 400, '2026-12-09'),
(10, 'Mira Joshi', 'Hilltop College', 'Painting', 150, '2026-12-10'),
(11, 'Arjun Patel', 'Sunrise Arts College', 'Dance', 300, '2026-12-11'),
(12, 'Diya Mehta', 'Riverdale College', 'Drama', 400, '2026-12-12');

INSERT INTO counter_registrations
VALUES
(101, 'Aarav Shah', 'Sunrise Arts College', 'Dance', 300, '2026-12-01'),
(102, 'Priya Patel', 'Greenfield College', 'Singing', 200, '2026-12-02'),
(103, 'Rahul Mehta', 'Sunrise Arts College', 'Coding', 500, '2026-12-03'),
(104, 'Neha Joshi', 'Riverdale College', 'Painting', 150, '2026-12-04'),
(105, 'Sahil Shah', 'Hilltop College', 'Drama', 400, '2026-12-05'),
(106, 'Tina Patel', 'Greenfield College', 'Dance', 300, '2026-12-06'),
(107, 'Om Desai', 'Riverdale College', 'Singing', 200, '2026-12-07'),
(108, 'Isha Shah', 'Sunrise Arts College', 'Coding', 500, '2026-12-08'),
(109, 'Manav Joshi', 'Hilltop College', 'Painting', 150, '2026-12-09'),
(110, 'Khushi Mehta', 'Greenfield College', 'Drama', 400, '2026-12-10'),
(111, 'Yash Patel', 'Riverdale College', 'Dance', 300, '2026-12-11'),
(112, 'Nisha Shah', 'Sunrise Arts College', 'Photography', 250, '2026-12-12');




-- Q2

SELECT
reg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
'Online' AS source
FROM online_registrations

UNION ALL

SELECT
eg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
    'Counter' AS source
FROM counter_registrations

ORDER BY reg_date;


-- Q3
-- Matching UNION ALL query returns 24 rows.

SELECT
student_name,
college,
event_name
FROM online_registrations

UNION

SELECT
student_name,
college,
event_name
FROM counter_registrations;


-- Q4

CREATE TABLE workshop_registrations (
student_name VARCHAR(50),
reg_id INT PRIMARY KEY,
event_name VARCHAR(50),
college VARCHAR(100),
reg_date DATE,
fee_inr INT
);

INSERT INTO workshop_registrations
VALUES
('Aditi Shah', 201, 'AI Workshop', 'Sunrise Arts College', '2026-12-13', 500),
('Rohan Patel', 202, 'Web Development', 'Greenfield College', '2026-12-14', 400),
('Meera Joshi', 203, 'Python Workshop', 'Riverdale College', '2026-12-15', 300),
('Kabir Mehta', 204, 'AI Workshop', 'Hilltop College', '2026-12-16', 500),
('Sara Desai', 205, 'Web Development', 'Sunrise Arts College', '2026-12-17', 400),
('Nikhil Shah', 206, 'Python Workshop', 'Greenfield College', '2026-12-18', 300);


SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Online' AS source
FROM online_registrations

UNION ALL

SELECT
reg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
'Counter' AS source
FROM counter_registrations

UNION ALL

SELECT
reg_id,
student_name,
college,
event_name,
fee_inr,
reg_date,
'Workshop' AS source
FROM workshop_registrations

ORDER BY reg_date;