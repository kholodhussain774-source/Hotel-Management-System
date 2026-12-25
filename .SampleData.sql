USE HotelManagementDB;
GO

-- =====================================
-- 1. Departments
-- =====================================
INSERT INTO Department (dept_id, dept_name, leader_id, description)
VALUES
(1, 'Reception', NULL, 'Front desk department'),
(2, 'Housekeeping', NULL, 'Room cleaning department'),
(3, 'Management', NULL, 'Hotel management department');

-- =====================================
-- 2. Employees
-- =====================================
INSERT INTO Employee
(emp_id, full_name, emp_email, job_title, hire_date, salary, dept_id, leader_id)
VALUES
(101, 'Ahmed Hassan', 'ahmed@hotel.com', 'General Manager', '2022-01-10', 15000, 3, NULL),
(102, 'Mona Ali', 'mona@hotel.com', 'Reception Manager', '2023-03-15', 9000, 1, 101),
(103, 'Omar Samy', 'omar@hotel.com', 'Housekeeping Manager', '2023-06-20', 8500, 2, 101);

UPDATE Department SET leader_id = 101 WHERE dept_id = 3;
UPDATE Department SET leader_id = 102 WHERE dept_id = 1;
UPDATE Department SET leader_id = 103 WHERE dept_id = 2;

-- =====================================
-- 3. Room Types
-- =====================================
INSERT INTO Room_Type
(type_id, type_name, price_per_night, capacity, description)
VALUES
(1, 'Standard', 1000, 2, 'Standard hotel room'),
(2, 'Deluxe', 1800, 3, 'Deluxe room with extra space'),
(3, 'Suite', 3000, 4, 'Luxury hotel suite');

-- =====================================
-- 4. Rooms
-- =====================================
INSERT INTO Room
(room_id, type_id, room_number, floor_number, room_status, description)
VALUES
(1, 1, 101, 1, 'Available', 'Standard room'),
(2, 1, 102, 1, 'Available', 'Standard room'),
(3, 2, 201, 2, 'Available', 'Deluxe room'),
(4, 2, 202, 2, 'Available', 'Deluxe room'),
(5, 3, 301, 3, 'Available', 'Luxury suite');

-- =====================================
-- 5. Customers
-- =====================================
INSERT INTO Customer
(cust_id, full_name, email, address, nationality, national_id, id_passport_number)
VALUES
(1, 'Ali Mohamed', 'ali@gmail.com', 'Cairo, Egypt', 'Egyptian', '29001011234567', 'EG10001'),
(2, 'Sara Ahmed', 'sara@gmail.com', 'Giza, Egypt', 'Egyptian', '29502021234567', 'EG10002'),
(3, 'John Smith', 'john@gmail.com', 'London, UK', 'British', NULL, 'UK20001'),
(4, 'Nour Hassan', 'nour@gmail.com', 'Mansoura, Egypt', 'Egyptian', '29803031234567', 'EG10003'),
(5, 'Mariam Adel', 'mariam@gmail.com', 'Alexandria, Egypt', 'Egyptian', '29604041234567', 'EG10004');

-- =====================================
-- 6. Customer Phones
-- =====================================
INSERT INTO Cust_Phone (phone1, phone2, cust_id)
VALUES
('01010000001', NULL, 1),
('01010000002', NULL, 2),
('01010000003', NULL, 3),
('01010000004', NULL, 4),
('01010000005', NULL, 5);

-- =====================================
-- 7. Bookings
-- =====================================
INSERT INTO Booking
(booking_id, booking_date, checkin_date, checkout_date, booking_status, total_amount, room_id, cust_id)
VALUES
(1001, '2026-11-01', '2026-11-05', '2026-11-07', 'Completed', 2000, 1, 1),
(1002, '2026-11-02', '2026-11-10', '2026-11-13', 'Completed', 3000, 2, 2),
(1003, '2026-11-03', '2026-11-15', '2026-11-17', 'Completed', 3600, 3, 3),
(1004, '2026-11-04', '2026-11-20', '2026-11-22', 'Completed', 3600, 4, 4),
(1005, '2026-11-05', '2026-11-25', '2026-11-27', 'Completed', 6000, 5, 5);

-- =====================================
-- 8. Payments
-- =====================================
INSERT INTO Payment
(pay_id, pay_date, pay_status, pay_method, pay_paid, booking_id)
VALUES
(1, '2026-11-07', 'Paid', 'Cash', 2000, 1001),
(2, '2026-11-13', 'Paid', 'Card', 3000, 1002),
(3, '2026-11-17', 'Paid', 'Cash', 3600, 1003),
(4, '2026-11-20', 'Paid', 'Card', 3600, 1004),
(5, '2026-11-25', 'Partial', 'Cash', 3000, 1005);

-- =====================================
-- 9. Feedback
-- =====================================
INSERT INTO Feedback (comment, rate, cust_id, booking_id)
VALUES
('Excellent service', 5, 1, 1001),
('Very good experience', 4, 2, 1002),
('Great room and staff', 5, 3, 1003);

-- =====================================
-- 10. Staff
-- =====================================
INSERT INTO Staff
(staff_id, full_name, job_title, shift_time, hire_date, salary, emp_id)
VALUES
(201, 'Mona Ali', 'Receptionist', 'Morning', '2023-03-15', 6000, 102),
(202, 'Omar Samy', 'Housekeeper', 'Evening', '2023-06-20', 5500, 103),
(203, 'Ahmed Hassan', 'Supervisor', 'Morning', '2022-01-10', 8000, 101);

-- =====================================
-- 11. Staff Phones
-- =====================================
INSERT INTO Staff_Phone (phone1, phone2, staff_id)
VALUES
('01120000001', NULL, 201),
('01120000002', NULL, 202),
('01120000003', NULL, 203);

-- =====================================
-- 12. Employee Phones
-- =====================================
INSERT INTO Emp_Phone (phone1, phone2, emp_id)
VALUES
('01230000001', NULL, 101),
('01230000002', NULL, 102),
('01230000003', NULL, 103);

-- =====================================
-- 13. Available Services
-- =====================================
INSERT INTO Available_Services
(service_id, ser_description, ser_price, ser_amount, available_status, staff_id)
VALUES
(401, 'Laundry Service', 150, 50, 'Available', 202),
(402, 'Room Cleaning', 100, 100, 'Available', 202),
(403, 'Room Service', 200, 40, 'Available', 201),
(404, 'Airport Transfer', 500, 20, 'Available', 203);

-- =====================================
-- 14. Services
-- =====================================
INSERT INTO Services
(ser_id, ser_date, quantity, ser_cost, service_id, cust_id)
VALUES
(501, '2026-11-06', 1, 150, 401, 1),
(502, '2026-11-11', 1, 100, 402, 2),
(503, '2026-11-16', 2, 400, 403, 3),
(504, '2026-11-21', 1, 500, 404, 4);

-- =====================================
-- 15. Provides
-- =====================================
INSERT INTO Provides (service_id, staff_id)
VALUES
(401, 202),
(402, 202),
(403, 201),
(404, 203);

-- =====================================
-- 16. Help
-- =====================================
INSERT INTO Help (cust_id, staff_id, service_id)
VALUES
(1, 202, 401),
(2, 202, 402),
(3, 201, 403),
(4, 203, 404);

-- =====================================
-- 17. Requests
-- =====================================
INSERT INTO Request (cust_id, service_id)
VALUES
(1, 401),
(2, 402),
(3, 403),
(4, 404);

-- =====================================
-- 18. Customer Employee Service
-- =====================================
INSERT INTO Customer_Employee_Service (cust_id, emp_id)
VALUES
(1, 101),
(2, 102),
(3, 103),
(4, 101),
(5, 102);

GO
